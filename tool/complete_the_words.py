"""Turn a plain paragraph into Complete the Words markup.

The first sentence stays intact. From the second sentence on, the second half
of every second word is removed (the longer half when the length is odd),
until 10 words have gaps. The output marks each gap as  mi[ght].

Usage: python3 tool/complete_the_words.py "Paragraph text..."
"""
import re
import sys


def make_gaps(text: str, gaps: int = 10) -> str:
    first_end = re.search(r'[.!?]\s', text).end()
    head, rest = text[:first_end], text[first_end:]
    out, count, index = [], 0, 0
    for token in re.split(r'(\s+)', rest):
        m = re.fullmatch(r"([A-Za-z']+)(\W*)", token)
        if not m or count >= gaps:
            out.append(token)
            continue
        index += 1
        word, punct = m.groups()
        if index % 2 == 0 and len(word) >= 2:
            keep = len(word) // 2
            out.append(f'{word[:keep]}[{word[keep:]}]{punct}')
            count += 1
        else:
            out.append(token)
    if count < gaps:
        raise SystemExit(f'Only {count} gaps: the paragraph is too short.')
    return head + ''.join(out)


if __name__ == '__main__':
    print(make_gaps(sys.argv[1]))
