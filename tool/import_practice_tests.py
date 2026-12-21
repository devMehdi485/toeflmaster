"""Import the TOEFL iBT-style practice tests (PDF booklets and MP3 clips) into
the content bank.

Each booklet holds one full test in the 2026 format: two Reading modules, two
Listening modules, Writing, Speaking, the answer key and model answers. The
importer turns them into the JSON format of docs/CONTENT_FORMAT.md:

- every item gets an id that starts with its test number (pt01-...);
- levels 1 to 5 come from text difficulty, split into five equal groups per
  task type, so the adaptive engine finds items at every level;
- questions get a blocker from their type (vocabulary, inference, detail...),
  a hint, and an explanation that quotes the sentence the answer comes from;
- the per-item MP3 clips are re-encoded to small Opus files.

Usage:
    python3 tool/import_practice_tests.py PDF_DIR AUDIO_DIR

PDF_DIR holds TOEFL_Practice_Test_NN.pdf, AUDIO_DIR holds Test_NN/ folders.
Options: --out (default assets/content/practice_tests), --audio-out
(default assets/audio), --no-audio, --bitrate (default 24k).

Needs pdftotext (poppler-utils), and ffmpeg with libopus for the audio.
"""

import argparse
import json
import math
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

# --------------------------------------------------------------------------
# Reading the booklets


class ParseError(Exception):
    pass


FOOTER = re.compile(r'^\s*TOEFL iBT-style Practice Test \d+\s+\d+\s*$')
SECTIONS = [
    'Reading Section, Module 1',
    'Reading Section, Module 2',
    'Listening Section, Module 1',
    'Listening Section, Module 2',
    'Writing Section',
    'Speaking Section',
    'Answer Key',
    'Writing - Model Answers',
    'Speaking - Model Answers',
]
Q_RE = re.compile(r'^\s*(\d+)\.\s+(.*)$')
OPT_RE = re.compile(r'^\s*\(([A-D])\)\s+(.*)$')
AUDIO_RE = re.compile(r'^\[Audio ([LS]\d?-\d+)\]\s*')
SPEAKER_RE = re.compile(r"^([A-ZÀ-Ö][\w.'\- ]{0,30}?):\s+(.*)$")
READ_RE = re.compile(r'^\s*Read (?:a|an) .+\.$')
LISTEN_RE = re.compile(r'^\s*\[Audio (L\d-\d+)\] (Listen to .+)$')


def booklet_lines(pdf):
    raw = subprocess.run(
        ['pdftotext', '-layout', str(pdf), '-'],
        capture_output=True, text=True, check=True,
    ).stdout
    raw = (raw.replace('\u00ad', '-').replace('\f', '\n')
           .replace('\u00a0', ' ').replace('\ufb01', 'fi')
           .replace('\ufb02', 'fl'))
    return [l.rstrip() for l in raw.split('\n') if not FOOTER.match(l)]


def split_sections(lines):
    found, start = [], 0
    for name in SECTIONS:
        for i in range(start, len(lines)):
            if lines[i].strip() == name:
                found.append(i)
                start = i + 1
                break
        else:
            raise ParseError(f'section "{name}" not found')
    found.append(len(lines))
    return {name: lines[found[k] + 1:found[k + 1]]
            for k, name in enumerate(SECTIONS)}


def indent(line):
    return len(line) - len(line.lstrip())


def clean(text):
    text = re.sub(r'\s+', ' ', text).strip()
    # The painter is named by his surname alone, as in the rest of the text.
    return re.sub(r"\b[A-Z][a-z]+ (?=Monet\b)", '', text)


def paragraphs(lines):
    """Blank-line separated paragraphs, each joined into one string."""
    out, cur = [], []
    for l in lines:
        if l.strip():
            cur.append(l.strip())
        elif cur:
            out.append(clean(' '.join(cur)))
            cur = []
    if cur:
        out.append(clean(' '.join(cur)))
    return out


def parse_questions(lines, first):
    """Numbered questions with options (A)-(D), numbered from [first]."""
    qs, cur, target = [], None, None
    expected = first
    for l in lines:
        if not l.strip():
            continue
        m = Q_RE.match(l)
        if m and int(m.group(1)) == expected and (
                cur is None or len(cur['options']) == 4):
            cur = {'num': expected, 'prompt': m.group(2).strip(),
                   'options': []}
            qs.append(cur)
            expected += 1
            target = 'prompt'
            continue
        mo = OPT_RE.match(l)
        if mo and cur is not None and len(cur['options']) < 4:
            cur['options'].append(mo.group(2).strip())
            target = 'option'
            continue
        if cur is None:
            raise ParseError(f'text before question {first}: {l.strip()}')
        if target == 'option':
            cur['options'][-1] += ' ' + l.strip()
        else:
            cur['prompt'] += ' ' + l.strip()
    for q in qs:
        q['prompt'] = clean(q['prompt'])
        q['options'] = [clean(o) for o in q['options']]
        if len(q['options']) != 4:
            raise ParseError(f'question {q["num"]} has '
                             f'{len(q["options"])} options')
    return qs


def first_question_index(lines, number):
    for i, l in enumerate(lines):
        m = Q_RE.match(l)
        if m and int(m.group(1)) == number:
            return i
    raise ParseError(f'question {number} not found')


def text_block(lines):
    """A reading text: header lines, then paragraphs."""
    body = [l for l in lines if l.strip()]
    if not body:
        return []
    base = min(indent(l) for l in body)
    out, cur, started = [], [], False

    def flush():
        if cur:
            out.append(clean(' '.join(cur)))
            cur.clear()

    for l in lines:
        s = l.strip()
        if not s:
            flush()
            continue
        if re.match(r'^(To|From|Subject|Date|Re|Cc):\s', s) or s.startswith('●'):
            flush()
            out.append(s.lstrip('● ').strip())
            continue
        if not started and indent(l) >= base + 6:
            flush()
            out.append(s)
            continue
        started = True
        cur.append(s)
    flush()
    return out


def script_lines(lines):
    """Listening script: one entry per speaker turn."""
    out = []
    for l in lines:
        s = l.strip()
        if not s:
            continue
        m = SPEAKER_RE.match(s)
        if m:
            out.append({'speaker': m.group(1), 'text': m.group(2)})
        elif out:
            out[-1]['text'] += ' ' + s
        else:
            out.append({'speaker': None, 'text': s})
    for t in out:
        t['text'] = clean(t['text'])
        if t['speaker'] is None:
            del t['speaker']
    return out


def parse_reading(lines):
    start = next(i for i, l in enumerate(lines)
                 if 'Fill in the missing letters' in l)
    reads = [i for i, l in enumerate(lines) if READ_RE.match(l)]
    ctw = clean(' '.join(l.strip() for l in lines[start + 1:reads[0]]))
    blocks, number = [], 11
    for k, i in enumerate(reads):
        end = reads[k + 1] if k + 1 < len(reads) else len(lines)
        part = lines[i + 1:end]
        q = first_question_index(part, number)
        questions = parse_questions(part[q:], number)
        number += len(questions)
        blocks.append({
            'context': lines[i].strip(),
            'lines': text_block(part[:q]),
            'questions': questions,
        })
    return ctw, blocks


def parse_listening(lines):
    starts = [i for i, l in enumerate(lines) if LISTEN_RE.match(l)]
    head = lines[:starts[0]]
    c = next(i for i, l in enumerate(head) if 'Choose the best response' in l)
    responses = []
    for q in parse_questions(head[c + 1:], 1):
        m = AUDIO_RE.match(q['prompt'])
        if not m:
            raise ParseError(f'no audio tag in response item {q["num"]}')
        spoken = q['prompt'][m.end():]
        sm = SPEAKER_RE.match(spoken)
        line = ({'speaker': sm.group(1), 'text': sm.group(2)} if sm
                else {'text': spoken})
        responses.append({'audio': m.group(1), 'line': line,
                          'options': q['options'], 'num': q['num']})
    blocks, number = [], len(responses) + 1
    for k, i in enumerate(starts):
        end = starts[k + 1] if k + 1 < len(starts) else len(lines)
        part = lines[i + 1:end]
        q = first_question_index(part, number)
        questions = parse_questions(part[q:], number)
        number += len(questions)
        m = LISTEN_RE.match(lines[i])
        blocks.append({
            'audio': m.group(1),
            'context': m.group(2).strip(),
            'lines': script_lines(part[:q]),
            'questions': questions,
        })
    return responses, blocks


def parse_writing(lines):
    t1 = next(i for i, l in enumerate(lines) if 'Task 1 - Build a Sentence' in l)
    t2 = next(i for i, l in enumerate(lines) if 'Task 2 - Write an Email' in l)
    t3 = next(i for i, l in enumerate(lines)
              if 'Task 3 - Write for an Academic Discussion' in l)

    # Build a Sentence: prompt, template with blanks, word groups.
    items, cur = [], None
    for l in lines[t1 + 1:t2]:
        m = Q_RE.match(l)
        if m and (cur is None or cur['chunks'].endswith(']')):
            cur = {'num': int(m.group(1)), 'prompt': m.group(2).strip(),
                   'template': '', 'chunks': ''}
            items.append(cur)
            continue
        if cur is None:
            continue
        s = l.strip()
        if not s:
            continue
        if cur['chunks'] or s.startswith('['):
            cur['chunks'] += (' ' if cur['chunks'] else '') + s
        elif '_____' in s or cur['template']:
            cur['template'] += (' ' if cur['template'] else '') + s
        else:
            cur['prompt'] += ' ' + s
    for it in items:
        it['prompt'] = clean(it['prompt'])
        it['template'] = clean(it['template'])
        inner = it['chunks'].strip()[1:-1]
        it['chunks'] = [clean(c) for c in inner.split(' / ')]

    # Write an Email.
    paras = paragraphs(lines[t2 + 1:t3])
    scenario = paras[1]
    bullets = [clean(b) for b in re.findall(
        r'•\s*([^•]+?)(?=\s*•|\s*Write as much|$)',
        ' '.join(p for p in paras if '•' in p))]
    to = next(re.sub(r'^To:\s*', '', p) for p in
              (l.strip() for l in lines[t2:t3]) if p.startswith('To:'))
    subject = next(re.sub(r'^Subject:\s*', '', p) for p in
                   (l.strip() for l in lines[t2:t3])
                   if p.startswith('Subject:'))
    email = {'scenario': scenario, 'bullets': bullets, 'to': to,
             'subject': subject}

    # Academic Discussion.
    paras = paragraphs(lines[t3 + 1:])
    scen = next(p for p in paras if p.startswith('Your professor'))
    bullets = [clean(b) for b in re.findall(
        r'•\s*([^•]+?)(?=\s*•|\s*An effective|$)',
        ' '.join(p for p in paras if '•' in p))]
    posts = []
    for p in paras:
        m = SPEAKER_RE.match(p)
        if m and not p.startswith(('Your professor', 'In your response')):
            posts.append({'author': m.group(1), 'text': m.group(2)})
    professor = next(p for p in posts if p['author'] == 'Professor')
    students = [p for p in posts if p['author'] != 'Professor']
    if len(students) != 2:
        raise ParseError(f'discussion has {len(students)} student posts')
    discussion = {
        'scenario': re.sub(r"\s*Write a post responding.*$", '', scen),
        'bullets': bullets, 'professor': professor, 'students': students,
    }
    return items, email, discussion


def parse_speaking(lines):
    t1 = next(i for i, l in enumerate(lines) if 'Task 1 - Listen and Repeat' in l)
    t2 = next(i for i, l in enumerate(lines) if 'Task 2 - Take an Interview' in l)

    def task(part):
        q = first_question_index(part, 1)
        scenario = [p for p in paragraphs(part[:q])][-1]
        items, cur = [], None
        for l in part[q:]:
            m = Q_RE.match(l)
            if m and AUDIO_RE.match(m.group(2).strip()):
                cur = m.group(2).strip()
                items.append(cur)
            elif l.strip() and cur is not None:
                items[-1] += ' ' + l.strip()
        out = []
        for it in items:
            a = AUDIO_RE.match(it)
            spoken = it[a.end():]
            sm = SPEAKER_RE.match(spoken)
            out.append({'audio': a.group(1),
                        'text': clean(sm.group(2) if sm else spoken)})
        return scenario, out

    return task(lines[t1 + 1:t2]), task(lines[t2 + 1:])


def parse_key(lines):
    tables, sentences, section, mode, last = {}, {}, None, None, None
    for l in lines:
        s = l.strip()
        if s in SECTIONS[:4]:
            section, mode = s, 'table'
            tables[section] = {}
            continue
        if s == 'Writing - Build a Sentence':
            mode = 'bs'
            continue
        if s.startswith('Scoring the Writing'):
            mode = None
            continue
        if mode == 'table':
            for q, a in re.findall(r"(\d+)\s+([A-Za-z']+)", s):
                tables[section][int(q)] = a
        elif mode == 'bs' and s:
            m = re.match(r'^(\d+)\s{2,}(.+)$', s)
            if m:
                last = int(m.group(1))
                sentences[last] = m.group(2)
            elif last is not None:
                sentences[last] += ' ' + s
    return tables, {k: clean(v) for k, v in sentences.items()}


def wrapped_paragraphs(lines):
    """Text wrapped at a fixed width: a short line ends a paragraph."""
    body = [l.strip() for l in lines if l.strip()]
    if not body:
        return ''
    width = max(len(l) for l in body)
    out, cur = [], []
    for l in body:
        cur.append(l)
        if len(l) < 0.8 * width:
            out.append(' '.join(cur))
            cur = []
    if cur:
        out.append(' '.join(cur))
    return '\n\n'.join(clean(p) for p in out)


def parse_writing_models(lines):
    e = next(i for i, l in enumerate(lines) if 'Write an Email: model answer' in l)
    d = next(i for i, l in enumerate(lines)
             if 'Academic Discussion: model answer' in l)
    return wrapped_paragraphs(lines[e + 1:d]), wrapped_paragraphs(lines[d + 1:])


def parse_speaking_models(lines, questions):
    heads = [i for i, l in enumerate(lines)
             if re.match(r'^\s*Question \d+ \[Audio S-\d+-model\]', l)]
    out = []
    for k, i in enumerate(heads):
        end = heads[k + 1] if k + 1 < len(heads) else len(lines)
        text = clean(' '.join(l.strip() for l in lines[i + 1:end]))
        q = clean(questions[k])
        if not text.startswith(q):
            raise ParseError(f'model answer {k + 1} does not repeat its question')
        text = re.sub(r'\s*\(\d+ words\)\s*$', '', text[len(q):]).strip()
        out.append(text)
    return out


def parse_booklet(pdf):
    lines = booklet_lines(pdf)
    sec = split_sections(lines)
    topics_line = ' '.join(lines[:60])
    m = re.search(r'Topics in this test:(.*?)This is an original', topics_line)
    topics = [clean(t) for t in m.group(1).split(',')] if m else []
    reading = [parse_reading(sec[SECTIONS[0]]), parse_reading(sec[SECTIONS[1]])]
    listening = [parse_listening(sec[SECTIONS[2]]),
                 parse_listening(sec[SECTIONS[3]])]
    build, email, discussion = parse_writing(sec['Writing Section'])
    (lr_scenario, repeats), (ti_scenario, questions) = parse_speaking(
        sec['Speaking Section'])
    keys, sentences = parse_key(sec['Answer Key'])
    email['model'], discussion['model'] = parse_writing_models(
        sec['Writing - Model Answers'])
    models = parse_speaking_models(sec['Speaking - Model Answers'],
                                   [q['text'] for q in questions])
    return {
        'topics': topics, 'reading': reading, 'listening': listening,
        'build': build, 'sentences': sentences, 'email': email,
        'discussion': discussion, 'keys': keys,
        'repeat': {'scenario': lr_scenario, 'items': repeats},
        'interview': {'scenario': ti_scenario, 'items': questions,
                      'models': models},
    }


# --------------------------------------------------------------------------
# Text analysis: stems, sentences, difficulty

STOP = set('''a an the of to in on at for and or but is are was were be been
being it its this that these those with as by from about into than then so do
does did not no can could would should will may might must have has had he
she they we you i his her their our your my me him them us what which who whom
whose when where why how there here one some any all more most very also just
only if because after before during while up out over such other each every
according passage professor speaker man woman text author talk lecture
conversation announcement notice email post mainly main purpose likely
probably inferred infer imply suggest mention mentioned paragraph said say
says following best new big small good great many much get got make made take
took use used need want like people thing things way really well lot think
know going come go'''.split())


def stem(word):
    w = re.sub(r"[^a-z]", '', word.lower())
    for suf, rep in (('ies', 'y'), ('ing', ''), ('ed', ''), ('es', ''),
                     ('ly', ''), ('s', '')):
        if w.endswith(suf) and len(w) - len(suf) >= 3:
            w = w[:-len(suf)] + rep
            break
    if len(w) > 4 and w.endswith('e'):
        w = w[:-1]
    if len(w) > 2 and w.endswith('i'):
        w = w[:-1] + 'y'
    return w


def content_stems(text):
    return {stem(w) for w in re.findall(r"[A-Za-z']+", text)
            if w.lower() not in STOP and len(w) > 2}


SENTENCE_END = re.compile(
    r'(?<!\bMr\.)(?<!\bMs\.)(?<!\bDr\.)(?<!\bSt\.)(?<!\bMrs\.)'
    r'(?<!\bProf\.)(?<=[.!?])\s+(?=[A-Z"“])')


def sentences_of(lines):
    """(speaker, sentence) pairs from reading paragraphs or script turns."""
    out = []
    for i, l in enumerate(lines):
        speaker = l.get('speaker') if isinstance(l, dict) else None
        text = l['text'] if isinstance(l, dict) else l
        for s in SENTENCE_END.split(text):
            if s.strip():
                out.append({'speaker': speaker, 'text': s.strip(),
                            'para': i})
    return out


def syllables(word):
    w = word.lower()
    groups = re.findall(r'[aeiouy]+', w)
    n = len(groups)
    if w.endswith('e') and not w.endswith(('le', 'ee')) and n > 1:
        n -= 1
    return max(n, 1)


def grade(text):
    """Flesch-Kincaid grade level."""
    words = re.findall(r"[A-Za-z']+", text)
    if not words:
        return 0.0
    sents = max(len(re.findall(r'[.!?](?:\s|$)', text)), 1)
    syl = sum(syllables(w) for w in words)
    return 0.39 * len(words) / sents + 11.8 * syl / len(words) - 15.59


def long_ratio(text):
    words = re.findall(r"[A-Za-z']+", text)
    return sum(len(w) >= 8 for w in words) / max(len(words), 1)


def assign_levels(items, score):
    """Levels 1-5 in five equal groups, easiest first."""
    ranked = sorted(items, key=score)
    for rank, item in enumerate(ranked):
        item['level'] = 1 + rank * 5 // len(ranked)


# --------------------------------------------------------------------------
# Blockers, hints and explanations

def kind_of(prompt):
    p = prompt.lower()
    if re.search(r'closest in meaning|^the (word|phrase)|what does .* mean '
                 r'(when|by)', p):
        return 'vocab'
    if re.search(r'\bNOT\b|\bEXCEPT\b', prompt):
        return 'not'
    if re.search(r'main (purpose|idea|topic|point)|mainly (about|discuss)|'
                 r'primarily|what is being announced|best title', p):
        return 'main'
    if re.search(r'why does .* (mention|describe|compare|give|bring up|'
                 r'talk about)|in order to', p):
        return 'purpose'
    if re.search(r'infer|impl|probabl|most likely|suggest|attitude|opinion|'
                 r'feel about|concluded|next\?', p):
        return 'infer'
    return 'detail'


HINTS = {
    'vocab': 'Find the word in the text and try each option in its place.',
    'not': 'Three options are in the text. Check each one and keep the '
           'one you cannot find.',
    'main': 'Think about the text as a whole, not one detail.',
    'purpose': 'Ask what the example does at that point: explain, '
               'illustrate, contrast or support?',
    'infer': 'The answer is not written word for word. What must be true '
             'from what you read or heard?',
    'detail': 'Find the part of the text that matches the key words of the '
              'question. The right option says it in other words.',
}

RESPONSE_HINT = ('Think about what the speaker really wants: information, '
                 'help, permission or a reaction.')


def blocker_for(kind, short_text):
    if kind == 'vocab':
        return 'vocabulary'
    if kind in ('infer', 'purpose'):
        return 'inference'
    if kind == 'main':
        return 'detailComprehension' if short_text else 'inference'
    return 'detailComprehension'


def who(speaker):
    if not speaker:
        return 'The text says'
    if speaker in ('Man', 'Woman', 'Professor', 'Student', 'Speaker'):
        return f'The {speaker.lower()} says'
    return f'{speaker} says'


def quote(s, limit=220):
    t = s['text']
    if len(t) > limit:
        t = t[:limit].rsplit(' ', 1)[0] + '…'
    elif not t.endswith(('.', '!', '?', '…')):
        t += '.'
    return f'{who(s["speaker"])}: "{t}"'


def evidence(sents, prompt, options, answer, focus=None):
    """The sentence that best supports the right option, or None."""
    right = content_stems(options[answer])
    asked = content_stems(prompt)
    wrong = set().union(*(content_stems(o) for i, o in enumerate(options)
                          if i != answer)) - right
    df = {}
    for s in sents:
        for w in content_stems(s['text']):
            df[w] = df.get(w, 0) + 1
    asked = asked - right
    best, best_score, best_right = None, 0.0, 0
    for s in sents:
        if focus is not None and s['para'] != focus:
            continue
        if len(s['text'].split()) < 4:
            continue
        words = content_stems(s['text'])

        def idf(w):
            return 1 / df.get(w, 1)

        hit_right = right & words
        score = (1.5 * sum(idf(w) for w in hit_right)
                 + sum(idf(w) for w in asked & words)
                 - 0.5 * sum(idf(w) for w in wrong & words))
        if score > best_score:
            best, best_score, best_right = s, score, len(hit_right)
    if best is None or best_right == 0 or best_score < 1:
        return None
    return best


def lower_first(s):
    return s[:1].lower() + s[1:] if s and not s[:2].isupper() else s


def explain(kind, prompt, options, answer, sents, short_text):
    right = options[answer].rstrip('.')
    m = re.search(r'paragraph (\d)', prompt)
    focus = int(m.group(1)) - 1 if m else None
    if kind == 'vocab':
        word = re.search(r'["“]([^"”]+)["”]', prompt)
        if word:
            w = word.group(1)
            hit = next((s for s in sents if re.search(
                r'\b' + re.escape(w) + r'\b', s['text'], re.I)), None)
            base = f'Here "{w}" means "{right}".'
            if hit:
                return f'{quote(hit)} {base} Put "{right}" in its place: ' \
                       f'the sentence keeps its meaning.'
            return base
        return f'The right meaning here is "{right}".'
    if kind == 'not':
        return (f'The other three options are all in the text. "{right}" '
                f'is not mentioned, or the text says the opposite.')
    if kind == 'purpose':
        thing = re.search(r'(?:mention|describe|compare|give|bring up|talk '
                          r'about)\s+(.+?)\??$', prompt)
        target = thing.group(1) if thing else None
        hit = None
        if target:
            ts = content_stems(target)
            hit = max(sents, key=lambda s: len(ts & content_stems(s['text'])),
                      default=None)
            if hit and not ts & content_stems(hit['text']):
                hit = None
        hit = hit or evidence(sents, prompt, options, answer)
        reason = lower_first(right)
        start = f'{quote(hit)} ' if hit else ''
        return f'{start}The example is there {reason}.' if reason.startswith(
            'to ') else f'{start}Its role: {reason}.'
    if kind == 'main':
        intro = next((s for s in sents[:4] if re.search(
            r"\b(today|talk about|let's|look at|discuss|turn to)\b",
            s['text'], re.I)), None) if not short_text else None
        start = f'{quote(intro)} ' if intro else ''
        tip = (' In a notice, an email or a post, the title and the first '
               'lines usually state the purpose.' if short_text and sents
               and not sents[0]['speaker'] else '')
        return (f'{start}"{right}" covers the whole text. The other options '
                f'are too narrow, or are not what the text is about.{tip}')
    hit = evidence(sents, prompt, options, answer, focus)
    if hit is None and focus is not None:
        hit = evidence(sents, prompt, options, answer)
    if kind == 'infer':
        if hit:
            return (f'This is not stated directly. The clue: {quote(hit)} '
                    f'So the best answer is "{right}".')
        return (f'This is not stated directly: "{right}" is the only option '
                f'that follows from what you read or heard.')
    if hit:
        return f'{quote(hit)} That is what "{right}" says, in other words.'
    return (f'The answer is "{right}". The text says it in other words, so '
            f'look for the same idea rather than the same words.')


WH = {
    'when': 'a time', 'where': 'a place', 'why': 'a reason',
    'who': 'a person', 'which': 'a choice', 'whose': 'an owner',
    'how long': 'a length of time', 'how much': 'an amount',
    'how many': 'a number', 'how often': 'a frequency',
    'how far': 'a distance', 'what time': 'a time',
}


def explain_response(line, options, answer):
    said = line['text']
    right = options[answer]
    low = said.lower()
    wh = next((v for k, v in sorted(WH.items(), key=lambda kv: -len(kv[0]))
               if re.match(re.escape(k) + r"\b", low)), None)
    if said.endswith('?'):
        if re.match(r"(why don't|why not|how about|shall we|what about|"
                    r"should we|do you want to|would you like to)\b", low):
            kind = 'This is a suggestion: the right reply reacts to it.'
        elif re.match(r"(could|can|would|will) you|would you mind|do you mind|"
                      r"(can|could|may) i\b", low):
            kind = ('This is a request: the right reply accepts, refuses or '
                    'answers it.')
        elif re.search(r'\bor\b', low) and not wh:
            kind = ('The question offers a choice: the right reply picks one '
                    'option or answers the choice.')
        elif wh:
            word = re.match(r"(\w+)", low).group(1)
            kind = (f'This "{word}" question asks for {wh}: the right reply '
                    f'gives that information, directly or indirectly.')
        elif re.match(r"(didn't|don't|doesn't|isn't|aren't|wasn't|weren't|"
                      r"haven't|hasn't|won't|can't) ", low):
            kind = ('This negative question checks a fact: the right reply '
                    'confirms or corrects it.')
        elif low.startswith(('what', 'how')):
            kind = 'The question asks for information: only this reply gives it.'
        else:
            kind = ('This is a yes/no question: the right reply answers it, '
                    'even without saying "yes" or "no".')
    else:
        kind = ('This is news or a comment, not a question: the right reply '
                'reacts to it naturally.')
    heard = {w.lower(): stem(w) for w in re.findall(r"[A-Za-z']+", said)
             if w.lower() not in STOP and len(w) > 3}
    traps = []
    for i, o in enumerate(options):
        if i == answer:
            continue
        for k, w in enumerate(re.findall(r"[A-Za-z']+", o)):
            s = stem(w)
            if k == 0 and not re.search(r'\b' + w + r'\b', said):
                w = w.lower()
            if len(w) > 3 and w.lower() not in STOP and any(
                    s == h or (len(s) >= 4 and h.startswith(s[:4]))
                    for h in heard.values()) and w not in traps:
                traps.append(w)
    trap = (f' Other replies repeat words you heard ("{traps[0]}") but do '
            f'not answer the speaker.') if traps else ''
    return f'"{said}" → "{right}" {kind}{trap}'


EMBED = re.compile(r"\b(know|wonder|wondering|tell me|sure|ask|asked|idea|"
                   r"remember|explain|find out|understand|decide|show me)\b"
                   r".*?\b(what|why|where|when|who|which|how|whether|if)\b",
                   re.I)
AGREE = {'was': 'were', 'is': 'are', 'has': 'have', 'does': 'do',
         "doesn't": "don't", "wasn't": "weren't", "isn't": "aren't"}
TENSE = {'does': 'did', 'do': 'did', 'is': 'was', 'are': 'were',
         'has': 'had', 'have': 'had', 'will': 'would', 'can': 'could'}
AUX = {'do', 'does', 'did', 'is', 'are', 'was', 'were', 'has', 'have', 'had',
       'can', 'will', 'would', 'could'}


def explain_sentence(full, answer, extra):
    parts = [f'Correct sentence: "{full}"']
    m = EMBED.search(full)
    first_extra = extra[0] if extra else None
    if m:
        parts.append(f'After "{m.group(1)}", the question is embedded: use '
                     f'statement order ({m.group(2)} + subject + verb), not '
                     f'question order.')
        if first_extra and first_extra.lower() in AUX:
            parts.append(f'That is why "{first_extra}" is not used.')
            first_extra = None
    elif re.search(r'\b(more|less|\w+er) .*\bthan\b', full):
        parts.append('A comparison uses "more/less + adjective" or '
                     '"adjective + -er", then "than".')
    elif re.search(r'\b\w+ (that|which|who|whom|where|whose) ', full):
        rel = re.search(r'\b\w+ (that|which|who|whom|where|whose) ', full)
        parts.append(f'"{rel.group(1)}" starts a relative clause that '
                     f'describes the noun just before it.')
    if first_extra:
        x = first_extra.lower()
        partner = next((a for a in answer if ' ' not in a and ' ' not in x
                        and a.lower() != x and (
                            AGREE.get(x) == a.lower()
                            or AGREE.get(a.lower()) == x)), None)
        same = next((a for a in answer if ' ' not in a and ' ' not in x
                     and a.lower() != x and len(x) > 2
                     and stem(a) == stem(x)), None)
        if partner:
            parts.append(f'"{first_extra}" does not agree with its subject: '
                         f'the sentence needs "{partner}".')
        elif TENSE.get(x) in [a.lower() for a in answer] or any(
                TENSE.get(a.lower()) == x for a in answer):
            right = next(a for a in answer if TENSE.get(x) == a.lower()
                         or TENSE.get(a.lower()) == x)
            parts.append(f'"{first_extra}" is the wrong tense here: the '
                         f'sentence needs "{right}".')
        elif same:
            parts.append(f'"{first_extra}" is the wrong form here: the '
                         f'sentence needs "{same}".')
        else:
            parts.append(f'The extra word group "{first_extra}" does not fit.')
    return ' '.join(p if p.endswith(('.', '"')) else p + '.' for p in parts)


# --------------------------------------------------------------------------
# Building the bank


def title_case(s):
    small = {'a', 'an', 'the', 'and', 'or', 'of', 'in', 'on', 'at', 'to',
             'for', 'with', 'from', 'by'}
    words = s.split()
    return ' '.join(w if w[:1].isupper() else
                    (w if i and w in small else w[:1].upper() + w[1:])
                    for i, w in enumerate(words))


def main_word(text):
    """The most repeated content word of a paragraph, as a short title."""
    forms = {}
    for w in re.findall(r"[A-Za-z]{4,}", re.sub(r'_ ?', '', text)):
        if w.lower() not in STOP:
            forms.setdefault(stem(w), []).append(w.lower())
    if not forms:
        return None
    top = max(forms.values(), key=len)
    if len(top) < 2:
        return None
    word = max(set(top), key=top.count)
    return word[:1].upper() + word[1:]


def topic_score(topic, text, strict):
    """How well a topic from the booklet's cover names a text."""
    ts = content_stems(topic)
    words = [stem(w) for w in re.findall(r"[A-Za-z']+", text)
             if w.lower() not in STOP]
    hits = {t: words.count(t) for t in ts}
    covered = sum(1 for v in hits.values() if v)
    if not ts or covered == 0 or (strict and covered < len(ts)):
        return 0
    return covered / len(ts) * 10 + sum(min(v, 3) for v in hits.values())


def assign_topics(topics, cands):
    """Gives each topic to the text it fits best. Texts that already have a
    title still take part, so that their topic is not given to another."""
    pairs = sorted(((topic_score(t, c['text'], c['strict']), ti, ci)
                    for ti, t in enumerate(topics)
                    for ci, c in enumerate(cands)), reverse=True)
    topics_done, cands_done = set(), set()
    for score, ti, ci in pairs:
        if score <= 0 or ti in topics_done or ci in cands_done:
            continue
        topics_done.add(ti)
        cands_done.add(ci)
        if cands[ci]['apply']:
            cands[ci]['apply'](title_case(topics[ti]))


def build_ctw(raw, answers, n, module, title):
    gaps = list(re.finditer(r"([A-Za-z']*)((?:_ ?)+_|_)", raw))
    if len(gaps) != 10:
        raise ParseError(f'test {n} module {module}: {len(gaps)} gaps')
    out, last = [], 0
    for k, g in enumerate(gaps):
        missing = answers[k + 1]
        if len(missing) != g.group(2).count('_'):
            raise ParseError(f'test {n} module {module} gap {k + 1}: '
                             f'"{missing}" does not fill {g.group(0)}')
        out.append(raw[last:g.start()])
        out.append(f'{g.group(1)}[{missing}]')
        last = g.end()
    out.append(raw[last:])
    return {'id': f'pt{n:02d}-r{module}-ctw', 'level': 0, 'title': title,
            'timeLimitSec': 180, 'text': clean(''.join(out))}


def question_json(set_id, k, q, key, sents, short_text):
    answer = 'ABCD'.index(key)
    kind = kind_of(q['prompt'])
    return {
        'id': f'{set_id}-q{k + 1}',
        'prompt': q['prompt'],
        'options': q['options'],
        'answer': answer,
        'explanation': explain(kind, q['prompt'], q['options'], answer,
                               sents, short_text),
        'blocker': blocker_for(kind, short_text),
        'hint': HINTS[kind],
    }


def reading_title(block):
    ctx = block['context']
    lines = block['lines']
    if 'email' in ctx:
        subj = next((l for l in lines if l.startswith('Subject:')), None)
        return re.sub(r'^Subject:\s*(Re:\s*)?', '', subj) if subj else 'Email'
    return lines[0] if lines else 'Reading'


def time_for(type_, count):
    return {
        'readDailyLife': 120 if count <= 2 else 150,
        'readAcademicPassage': 360,
        'listenChooseResponse': 30,
        'listenConversation': 90,
        'listenAnnouncement': 90,
        'listenAcademicTalk': 180,
    }[type_]


def clip(n, tag):
    return f'assets/audio/pt{n:02d}-{tag}.ogg'


def convert(n, test):
    cands = []

    def candidate(text, apply=None, strict=False):
        cands.append({'text': text, 'apply': apply, 'strict': strict})

    def set_title(item):
        def apply(t):
            item['title'] = t
        return apply

    reading, ctws, listening = [], [], []
    for m, (ctw, blocks) in enumerate(test['reading'], start=1):
        key = test['keys'][SECTIONS[m - 1]]
        daily = 0
        for b in blocks:
            academic = 'academic' in b['context']
            daily += 0 if academic else 1
            set_id = (f'pt{n:02d}-r{m}-ap' if academic
                      else f'pt{n:02d}-r{m}-d{daily}')
            type_ = 'readAcademicPassage' if academic else 'readDailyLife'
            lines = b['lines']
            post = b['context'] == 'Read a social media post.'
            if academic:
                title, lines = lines[0], lines[1:]
            elif post:
                title = f'Post by {lines[0]}'
            else:
                title = reading_title(b)
            sents = sentences_of(lines)
            reading.append({
                'id': set_id, 'type': type_, 'level': 0, 'title': title,
                'context': b['context'],
                'timeLimitSec': time_for(type_, len(b['questions'])),
                'lines': lines,
                'questions': [question_json(set_id, k, q, key[q['num']],
                                            sents, not academic)
                              for k, q in enumerate(b['questions'])],
            })
            body = ' '.join(lines)
            candidate((title + ' ') * 3 + body if academic or not post
                      else body, set_title(reading[-1]) if post else None)
        ctws.append(build_ctw(ctw, key, n, m, main_word(ctw) or
                              f'Test {n}, Module {m}'))
        candidate(re.sub(r'_ ?', '', ctw), set_title(ctws[-1]))

    for m, (responses, blocks) in enumerate(test['listening'], start=1):
        key = test['keys'][SECTIONS[m + 1]]
        for r in responses:
            set_id = f'pt{n:02d}-l{m}-cr{r["num"]:02d}'
            answer = 'ABCD'.index(key[r['num']])
            listening.append({
                'id': set_id, 'type': 'listenChooseResponse', 'level': 0,
                'title': 'Choose a Response',
                'context': 'Listen to the speaker and choose the best '
                           'response.',
                'timeLimitSec': 30, 'audio': clip(n, r['audio']),
                'lines': [r['line']],
                'questions': [{
                    'id': f'{set_id}-q1', 'prompt': 'Choose the best response.',
                    'options': r['options'], 'answer': answer,
                    'explanation': explain_response(r['line'], r['options'],
                                                    answer),
                    'blocker': 'inference', 'hint': RESPONSE_HINT,
                }],
            })
        counters = {}
        for b in blocks:
            ctx = b['context']
            type_ = ('listenConversation' if 'conversation' in ctx else
                     'listenAnnouncement' if 'announcement' in ctx else
                     'listenAcademicTalk')
            short = {'listenConversation': 'lc', 'listenAnnouncement': 'la',
                     'listenAcademicTalk': 'lt'}[type_]
            counters[short] = counters.get(short, 0) + 1
            set_id = f'pt{n:02d}-l{m}-{short}{counters[short]}'
            script = ' '.join(l['text'] for l in b['lines'])
            place = re.sub(r'^Listen to (an?|the) (talk|announcement|'
                           r'conversation)\s*', '', ctx).rstrip('.')
            if type_ == 'listenAcademicTalk':
                field = re.sub(r'^in (a|an) | class$', '', place)
                title = title_case(f'{field} lecture')
            elif type_ == 'listenAnnouncement':
                title = title_case(f'Announcement {place}'.strip())
            else:
                title = f'Conversation (Test {n})'
            sents = sentences_of(b['lines'])
            listening.append({
                'id': set_id, 'type': type_, 'level': 0, 'title': title,
                'context': ctx,
                'timeLimitSec': time_for(type_, len(b['questions'])),
                'audio': clip(n, b['audio']),
                'lines': b['lines'],
                'questions': [question_json(
                    set_id, k, q, key[q['num']], sents,
                    type_ != 'listenAcademicTalk')
                    for k, q in enumerate(b['questions'])],
            })
            item = listening[-1]
            if type_ == 'listenAcademicTalk':
                def add(t, item=item):
                    item['title'] += f': {t}'
                candidate(script, add, strict=True)
            elif type_ == 'listenConversation':
                candidate(script, set_title(item), strict=True)
            else:
                candidate(script)

    build = []
    for it in test['build']:
        full = test['sentences'][it['num']]
        build.append(build_sentence(n, it, full))

    email, disc = test['email'], test['discussion']
    subject = email['subject']
    writing = [
        {
            'id': f'pt{n:02d}-w-email', 'type': 'writeEmail', 'level': 0,
            'title': subject, 'minWords': 80, 'timeLimitSec': 420,
            'scenario': email['scenario'], 'emailTo': email['to'],
            'emailSubject': subject, 'bullets': email['bullets'],
            'modelAnswer': email['model'],
        },
        {
            'id': f'pt{n:02d}-w-disc', 'type': 'academicDiscussion',
            'level': 0,
            'title': discussion_title(disc),
            'minWords': 100, 'timeLimitSec': 600,
            'scenario': disc['scenario'], 'bullets': disc['bullets'],
            'professor': {'author': 'Professor',
                          'text': disc['professor']['text']},
            'students': disc['students'], 'modelAnswer': disc['model'],
        },
    ]

    rep, inter = test['repeat'], test['interview']
    speaking_repeat = {
        'id': f'pt{n:02d}-s-lr', 'level': 0,
        'title': repeat_title(rep['scenario'], n),
        'scenario': rep['scenario'] + ' Repeat only once.'
        if 'only once' not in rep['scenario'] else rep['scenario'],
        'sentences': [i['text'] for i in rep['items']],
        'audio': [clip(n, i['audio']) for i in rep['items']],
    }
    speaking_interview = {
        'id': f'pt{n:02d}-s-ti', 'level': 0,
        'title': interview_title(inter['scenario'], n),
        'scenario': inter['scenario'],
        'questions': [i['text'] for i in inter['items']],
        'modelAnswers': inter['models'],
        'audio': [clip(n, i['audio']) for i in inter['items']],
        'answerSeconds': 45,
    }
    candidate(rep['scenario'] + ' ' + ' '.join(speaking_repeat['sentences']))
    candidate(inter['scenario'] + ' ' + ' '.join(
        speaking_interview['questions']))
    candidate(email['scenario'] + ' ' + email['subject'])
    assign_topics(test['topics'], cands)
    return {
        'completeTheWords': ctws, 'reading': reading,
        'listening': listening, 'build': build, 'writing': writing,
        'repeat': [speaking_repeat], 'interview': [speaking_interview],
    }


def discussion_title(disc):
    m = re.search(r'class on ([^.]+)', disc['scenario'])
    field = title_case(m.group(1)) if m else 'Class'
    return f'{field} Discussion'


def repeat_title(scenario, n):
    m = re.search(r'(?:work|volunteer|help|helping|working|employee|job|'
                  r'guide|intern) (?:at|in|on) (?:a|an|the) ([^.,]+?)'
                  r'(?:\.|,| during| for)', scenario)
    return title_case(m.group(1)) if m else f'Listen and Repeat (Test {n})'


def interview_title(scenario, n):
    m = re.search(r'(?:study|survey|research|project|interview) (?:about|on) '
                  r'([^.,]+)', scenario)
    return title_case(m.group(1)) if m else f'Interview (Test {n})'


def build_sentence(n, it, full):
    blanks = it['template'].count('_____')
    pieces = re.split(r'(?:_____\s*)+', it['template'], maxsplit=1)
    prefix = pieces[0].strip()
    suffix = pieces[1].strip() if len(pieces) > 1 else ''
    if '_____' in suffix:
        raise ParseError(f'test {n} sentence {it["num"]}: blanks are not '
                         f'together')

    def norm(s):
        return re.sub(r"[^a-z' ]", '', s.lower().replace('’', "'")).split()

    middle = norm(full)
    pre, suf = norm(prefix), norm(suffix)
    if middle[:len(pre)] != pre or (suf and middle[-len(suf):] != suf):
        raise ParseError(f'test {n} sentence {it["num"]}: "{full}" does not '
                         f'match "{it["template"]}"')
    middle = middle[len(pre):len(middle) - len(suf) if suf else None]
    chunks = it['chunks']

    def solve(rest, left, used):
        if not rest:
            return [] if len(used) == blanks else None
        if len(used) == blanks:
            return None
        for i in left:
            words = norm(chunks[i])
            if rest[:len(words)] == words:
                found = solve(rest[len(words):], [j for j in left if j != i],
                              used + [i])
                if found is not None:
                    return [i] + found
        return None

    order = solve(middle, list(range(len(chunks))), [])
    if order is None:
        raise ParseError(f'test {n} sentence {it["num"]}: cannot place the '
                         f'word groups of "{full}"')
    answer = [chunks[i] for i in order]
    extra = [c for i, c in enumerate(chunks) if i not in order]
    return {
        'id': f'pt{n:02d}-w-bs{it["num"]:02d}', 'level': 0,
        'prompt': it['prompt'], 'prefix': prefix, 'suffix': suffix,
        'answer': answer, 'distractors': extra,
        'explanation': explain_sentence(full, answer, extra),
    }


def level_all(bank):
    def text_of(lines):
        return ' '.join(l['text'] if isinstance(l, dict) else l for l in lines)

    assign_levels(bank['completeTheWords'], lambda c: grade(
        re.sub(r'[\[\]]', '', c['text'])) + 20 * long_ratio(c['text']))
    for type_ in ('readDailyLife', 'readAcademicPassage'):
        assign_levels([s for s in bank['reading'] if s['type'] == type_],
                      lambda s: grade(text_of(s['lines']))
                      + 20 * long_ratio(text_of(s['lines'])))
    for type_ in ('listenChooseResponse', 'listenConversation',
                  'listenAnnouncement', 'listenAcademicTalk'):
        def score(s):
            text = text_of(s['lines'])
            base = grade(text) + 20 * long_ratio(text)
            if type_ == 'listenChooseResponse':
                low = text.lower()
                direct = re.match(r'(what|where|when|who|which|how)\b', low) \
                    and not re.match(r'how about', low)
                statement = not text.endswith('?')
                score = 0 if direct else (3 if statement else 1.5)
                return len(text.split()) / 3 + base / 3 + score
            return base + len(text.split()) / 40
        assign_levels([s for s in bank['listening'] if s['type'] == type_],
                      score)
    assign_levels(bank['build'], lambda b: len(b['answer']) * 2
                  + len(' '.join(b['answer']).split())
                  + 2 * bool(b['distractors'])
                  + 3 * bool(EMBED.search(' '.join(b['answer']))))
    for type_ in ('writeEmail', 'academicDiscussion'):
        assign_levels([t for t in bank['writing'] if t['type'] == type_],
                      lambda t: grade(t['scenario'] + ' ' + (
                          t.get('professor') or {}).get('text', ''))
                      + 20 * long_ratio(t['scenario']))
    assign_levels(bank['repeat'], lambda r: sum(
        len(s.split()) for s in r['sentences']) + grade(' '.join(r['sentences'])))
    assign_levels(bank['interview'], lambda r: grade(' '.join(r['questions']))
                  + 20 * long_ratio(' '.join(r['questions'])))


def encode_audio(audio_dir, out_dir, bank, bitrate):
    jobs = []
    for s in bank['listening']:
        jobs.append(s['audio'])
    for r in bank['repeat'] + bank['interview']:
        jobs.extend(r['audio'])
    out_dir.mkdir(parents=True, exist_ok=True)

    def run(asset):
        m = re.match(r'assets/audio/pt(\d+)-(.+)\.ogg$', asset)
        src = audio_dir / f'Test_{m.group(1)}' / f'{m.group(2)}.mp3'
        dst = out_dir / Path(asset).name
        if not src.exists():
            return f'missing {src}'
        if dst.exists() and dst.stat().st_mtime >= src.stat().st_mtime:
            return None
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', str(src),
                        '-ac', '1', '-c:a', 'libopus', '-b:a', bitrate,
                        '-application', 'voip', '-map_metadata', '-1',
                        str(dst)], check=True)
        return None

    with ThreadPoolExecutor() as pool:
        errors = [e for e in pool.map(run, jobs) if e]
    if errors:
        raise SystemExit('\n'.join(errors))
    return len(jobs)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    ap.add_argument('pdf_dir', type=Path)
    ap.add_argument('audio_dir', type=Path)
    ap.add_argument('--out', type=Path,
                    default=Path('assets/content/practice_tests'))
    ap.add_argument('--audio-out', type=Path, default=Path('assets/audio'))
    ap.add_argument('--no-audio', action='store_true')
    ap.add_argument('--bitrate', default='24k')
    args = ap.parse_args()

    bank = {k: [] for k in ('completeTheWords', 'reading', 'listening',
                            'build', 'writing', 'repeat', 'interview')}
    pdfs = sorted(args.pdf_dir.glob('TOEFL_Practice_Test_*.pdf'))
    if not pdfs:
        raise SystemExit(f'No TOEFL_Practice_Test_*.pdf in {args.pdf_dir}')
    failed = 0
    for pdf in pdfs:
        n = int(re.search(r'(\d+)\.pdf$', pdf.name).group(1))
        try:
            part = convert(n, parse_booklet(pdf))
        except (ParseError, StopIteration, KeyError, IndexError,
                AttributeError) as e:
            failed += 1
            print(f'{pdf.name}: skipped ({type(e).__name__}: {e})',
                  file=sys.stderr)
            continue
        for k in bank:
            bank[k].extend(part[k])
    level_all(bank)

    args.out.mkdir(parents=True, exist_ok=True)
    files = {
        'reading': {'version': 2, 'completeTheWords': bank['completeTheWords'],
                    'sets': bank['reading']},
        'listening': {'version': 2, 'sets': bank['listening']},
        'writing': {'version': 2, 'buildSentence': bank['build'],
                    'tasks': bank['writing']},
        'speaking': {'version': 2, 'listenAndRepeat': bank['repeat'],
                     'interviews': bank['interview']},
    }
    for name, data in files.items():
        (args.out / f'{name}.json').write_text(
            json.dumps(data, ensure_ascii=False, indent=1) + '\n',
            encoding='utf-8')
    clips = 0 if args.no_audio else encode_audio(
        args.audio_dir, args.audio_out, bank, args.bitrate)
    print(f'{len(pdfs) - failed} tests imported, {failed} skipped: '
          f'{len(bank["completeTheWords"])} Complete the Words, '
          f'{len(bank["reading"])} reading sets, '
          f'{len(bank["listening"])} listening sets, '
          f'{len(bank["build"])} sentences, {len(bank["writing"])} writing '
          f'tasks, {len(bank["repeat"]) + len(bank["interview"])} speaking '
          f'sets, {clips} audio clips.')
    if failed:
        sys.exit(1)


if __name__ == '__main__':
    main()
