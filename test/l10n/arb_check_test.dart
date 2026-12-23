// Automatic checks on the translations (lib/l10n/app_*.arb and
// assets/content/i18n/*.json). They catch what a reviewer should not have
// to: missing or extra strings, broken placeholders, plural forms the
// language needs, English left untranslated, forbidden names, strings too
// long for their place. See docs/i18n/REVIEW.md.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/l10n/languages.dart';

Map<String, dynamic> _json(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

/// Placeholder names and plural/select selectors of an ICU message.
class Icu {
  Icu(this.source) {
    _message(0, nested: false);
  }

  final String source;
  final names = <String>{};

  /// For each plural argument, the selectors it uses (`one`, `=1`, …).
  final plurals = <String, Set<String>>{};

  int _message(int i, {required bool nested}) {
    while (i < source.length) {
      final c = source[i];
      if (c == '}') {
        if (nested) return i;
        throw FormatException('unmatched }', source, i);
      }
      i = c == '{' ? _argument(i + 1) : i + 1;
    }
    if (nested) throw FormatException('unclosed {', source, i);
    return i;
  }

  int _argument(int i) {
    final name = RegExp(r'\s*(\w+)\s*').matchAsPrefix(source, i);
    if (name == null) throw FormatException('bad argument', source, i);
    names.add(name.group(1)!);
    i = name.end;
    if (source[i] == '}') return i + 1;
    final type = RegExp(r',\s*(\w+)\s*,').matchAsPrefix(source, i);
    if (type == null) throw FormatException('bad argument type', source, i);
    i = type.end;
    final selectors = <String>{};
    while (true) {
      i = RegExp(r'\s*').matchAsPrefix(source, i)!.end;
      if (source[i] == '}') break;
      final sel = RegExp(r'(=\d+|\w+)\s*\{').matchAsPrefix(source, i);
      if (sel == null) throw FormatException('bad selector', source, i);
      selectors.add(sel.group(1)!);
      i = _message(sel.end, nested: true) + 1;
    }
    if (type.group(1) == 'plural') plurals[name.group(1)!] = selectors;
    return i + 1;
  }

  /// The text a reader sees, without the placeholders.
  String get visible => source.replaceAll(RegExp(r'\{\w+\}'), '');
}

/// CLDR cardinal plural categories, as package:intl applies them.
const _categories = <String, Set<String>>{
  'en': {'one', 'other'},
  'fr': {'one', 'many', 'other'},
  'es': {'one', 'many', 'other'},
  'pt': {'one', 'many', 'other'},
  'it': {'one', 'many', 'other'},
  'de': {'one', 'other'},
  'hi': {'one', 'other'},
  'bn': {'one', 'other'},
  'ur': {'one', 'other'},
  'ne': {'one', 'other'},
  'fa': {'one', 'other'},
  'tr': {'one', 'other'},
  'ru': {'one', 'few', 'many', 'other'},
  'uk': {'one', 'few', 'many', 'other'},
  'ar': {'zero', 'one', 'two', 'few', 'many', 'other'},
  'zh': {'other'},
  'zh_Hant': {'other'},
  'ja': {'other'},
  'ko': {'other'},
  'vi': {'other'},
  'id': {'other'},
  'th': {'other'},
};

/// The categories a message must spell out: those whose forms differ for
/// common counts. `many` in French, Spanish, Portuguese and Italian only
/// concerns millions, so `other` covers it. In languages where `one` means
/// exactly 1, `=1` may stand for it.
bool _covers(String code, Set<String> selectors, String category) {
  if (selectors.contains(category)) return true;
  if (category == 'many' && {'fr', 'es', 'pt', 'it'}.contains(code)) {
    return true;
  }
  const oneIsExactlyOne = {'en', 'de', 'it', 'es', 'tr', 'ur', 'ne'};
  const looseOne = {'fr', 'pt', 'hi', 'bn', 'fa'};
  if (category == 'one' &&
      (oneIsExactlyOne.contains(code) || looseOne.contains(code))) {
    return selectors.contains('=1');
  }
  if (category == 'zero' && code == 'ar') return selectors.contains('=0');
  if (category == 'two' && code == 'ar') return selectors.contains('=2');
  return false;
}

/// Names that must never reach the learner: the analysis engine is only
/// ever called "pedagogical analysis engine" / "offline analysis pack".
final _forbidden = RegExp(
  // Names with a version number, so that ordinary words (Spanish "llama",
  // Italian "gemma", French "mistral") are not caught.
  r'gemma[\s-]?\d|gemini|chat ?gpt|\bgpt-?\d|openai|claude[\s-]?\d|anthropic|'
  r'litert|llama[\s-]?\d|mistral[\s-]?\d|\bllm\b',
  caseSensitive: false,
);

void main() {
  final en = _json('lib/l10n/app_en.arb');
  final keys = [
    for (final k in en.keys)
      if (!k.startsWith('@')) k,
  ];
  final sameAsEnglish = _json('test/l10n/same_as_english.json');
  final arbs = {
    for (final l in appLanguages)
      if (l.code != 'en' && File('lib/l10n/app_${l.code}.arb').existsSync())
        l.code: _json('lib/l10n/app_${l.code}.arb'),
  };

  test('every English string has a description for translators', () {
    final missing = [
      for (final k in keys)
        if ((en['@$k'] as Map?)?['description'] == null) k,
    ];
    expect(missing, isEmpty);
  });

  test('English messages parse and declare their placeholders', () {
    for (final k in keys) {
      final icu = Icu(en[k] as String);
      final declared =
          ((en['@$k'] as Map?)?['placeholders'] as Map?)?.keys.toSet() ??
          const <String>{};
      expect(declared, icu.names, reason: k);
    }
  });

  for (final MapEntry(key: code, value: arb) in arbs.entries) {
    group('app_$code.arb', () {
      test('has exactly the English keys', () {
        final theirs = {
          for (final k in arb.keys)
            if (!k.startsWith('@')) k,
        };
        expect(theirs.difference(keys.toSet()), isEmpty, reason: 'extra');
        expect(keys.toSet().difference(theirs), isEmpty, reason: 'missing');
        expect(arb['@@locale'], code);
      });

      test('keeps every placeholder and the plural forms it needs', () {
        final problems = <String>[];
        for (final k in keys) {
          final value = arb[k];
          if (value is! String) continue;
          final Icu theirs;
          try {
            theirs = Icu(value);
          } on FormatException catch (e) {
            problems.add('$k: ${e.message}');
            continue;
          }
          final ours = Icu(en[k] as String);
          if (theirs.names.length != ours.names.length ||
              !theirs.names.containsAll(ours.names)) {
            problems.add('$k: placeholders ${theirs.names} != ${ours.names}');
          }
          for (final MapEntry(key: arg, value: sel) in theirs.plurals.entries) {
            final allowed = _categories[code]!;
            for (final s in sel) {
              if (!s.startsWith('=') && !allowed.contains(s)) {
                problems.add('$k: "$s" is not a plural category of $code');
              }
            }
            for (final c in allowed) {
              if (!_covers(code, sel, c)) {
                problems.add('$k: plural {$arg} needs "$c"');
              }
            }
          }
          if (ours.plurals.isNotEmpty && theirs.plurals.isEmpty) {
            problems.add('$k: the plural was dropped');
          }
        }
        expect(problems, isEmpty);
      });

      test('translates every string meant to be translated', () {
        final allowed = {
          ...(sameAsEnglish['*'] as List).cast<String>(),
          ...((sameAsEnglish[code] as List?) ?? const []).cast<String>(),
        };
        final untranslated = [
          for (final k in keys)
            if (arb[k] == en[k] &&
                !allowed.contains(k) &&
                RegExp('[A-Za-z]{3}').hasMatch(Icu(en[k] as String).visible))
              k,
        ];
        expect(untranslated, isEmpty);
      });

      test('keeps brand and test names, never names the engine', () {
        final problems = <String>[
          // Written the same in every language: the app name, the score
          // scale (scores always use a decimal point) and the coaches' names.
          for (final k in [
            'appTitle',
            'bandScale',
            'packStandard',
            'packCompact',
          ])
            if (arb[k] != en[k]) '$k: must stay "${en[k]}"',
        ];
        for (final k in keys) {
          final value = arb[k];
          if (value is! String) continue;
          if (_forbidden.hasMatch(value)) problems.add('$k: forbidden name');
          for (final name in ['TOEFL iBT', 'TOEFL MASTER', 'TOEFL', 'ETS']) {
            final english = (en[k] as String).contains(name);
            if (english && !value.contains(name)) {
              problems.add('$k: must keep "$name"');
              break;
            }
          }
        }
        expect(problems, isEmpty);
      });

      test('fits the space of each string', () {
        final problems = <String>[];
        for (final k in keys) {
          final value = arb[k];
          if (value is! String) continue;
          final description = (en['@$k'] as Map)['description'] as String;
          final ours = Icu(en[k] as String).visible.length;
          final theirs = Icu(value).visible.length;
          final int budget;
          if (description.startsWith('Bottom navigation tab')) {
            budget = 14;
          } else if (description.startsWith('Button label')) {
            budget = (ours * 1.7).ceil().clamp(30, 52);
          } else {
            budget = ours * 3 + 30;
          }
          if (theirs > budget) {
            problems.add('$k: $theirs characters, budget $budget: "$value"');
          }
        }
        expect(problems, isEmpty);
      });
    });
  }

  group('content translations (assets/content/i18n)', () {
    final english = <String, Map<String, String>>{};
    void walk(Object? o) {
      if (o is Map) {
        for (final field in ['explanation', 'hint']) {
          final v = o[field];
          if (v is String && v.trim().isNotEmpty) {
            (english[o['id'] as String] ??= {})[field] = v;
          }
        }
        o.values.forEach(walk);
      } else if (o is List) {
        o.forEach(walk);
      }
    }

    for (final name in ['reading', 'listening', 'writing', 'speaking']) {
      walk(_json('assets/content/$name.json'));
    }

    for (final l in appLanguages.where((l) => l.code != 'en')) {
      final file = File('assets/content/i18n/${l.code}.json');
      test('${l.code}.json translates every hint and explanation', () {
        expect(file.existsSync(), isTrue);
        final t = _json(file.path);
        final problems = <String>[];
        for (final MapEntry(key: id, value: fields) in english.entries) {
          for (final MapEntry(key: field, value: text) in fields.entries) {
            final translated = (t[id] as Map?)?[field];
            if (translated is! String || translated.trim().isEmpty) {
              problems.add('$id.$field: missing');
            } else if (translated == text) {
              problems.add('$id.$field: still in English');
            } else if (_forbidden.hasMatch(translated)) {
              problems.add('$id.$field: forbidden name');
            }
          }
        }
        for (final MapEntry(key: id, value: fields) in t.entries) {
          if (!english.containsKey(id)) {
            problems.add('$id: no such question');
            continue;
          }
          for (final field in (fields as Map).keys) {
            if (!english[id]!.containsKey(field)) {
              problems.add('$id.$field: no English text to translate');
            }
          }
        }
        expect(problems, isEmpty);
      });
    }
  });

  // Each language has its own quotation marks (docs/i18n/GLOSSARY.md):
  // straight typewriter quotes are only English.
  group('quotation marks', () {
    for (final l in appLanguages.where((l) => l.code != 'en')) {
      test('${l.code} uses its own quotation marks', () {
        final straight = <String>[];
        final arb = _json('lib/l10n/app_${l.code}.arb');
        for (final k in keys) {
          if (arb[k] is String && (arb[k] as String).contains('"')) {
            straight.add(k);
          }
        }
        final content = _json('assets/content/i18n/${l.code}.json');
        for (final MapEntry(key: id, value: fields) in content.entries) {
          for (final MapEntry(key: field, value: text)
              in (fields as Map).entries) {
            if ((text as String).contains('"')) straight.add('$id.$field');
          }
        }
        expect(straight, isEmpty);
      });
    }
  });

  // Right-to-left text quotes English with « », which mirror correctly.
  // Invisible marks keep English and its punctuation in place
  // (docs/i18n/GLOSSARY.md; tool/l10n/review_sheet.py adds them on import).
  group('right-to-left quotes', () {
    const neutral = r"[\s.,:;!?'’()\-]*";
    final rules = {
      RegExp("[.,…!?:;'’)]»"): 'add U+200E before »',
      RegExp(r'(^|\s)-[A-Za-z]'): 'add U+200E before the hyphen',
      RegExp('[A-Za-z]$neutral«'): 'add U+200F before «',
      RegExp('»$neutral[A-Za-z]'): 'add U+200F after »',
    };
    for (final l in appLanguages.where((l) => l.rtl)) {
      test('${l.code} keeps English quotes in place', () {
        final problems = <String>[];
        void check(String where, String text) {
          for (final MapEntry(key: rule, value: fix) in rules.entries) {
            if (rule.hasMatch(text)) problems.add('$where: $fix');
          }
          if (RegExp('[“”]').hasMatch(text)) {
            problems.add('$where: quote with « », not “ ”');
          }
        }

        final arb = _json('lib/l10n/app_${l.code}.arb');
        for (final k in keys) {
          if (arb[k] is String) check(k, arb[k] as String);
        }
        final content = _json('assets/content/i18n/${l.code}.json');
        for (final MapEntry(key: id, value: fields) in content.entries) {
          for (final MapEntry(key: field, value: text)
              in (fields as Map).entries) {
            check('$id.$field', text as String);
          }
        }
        expect(problems, isEmpty);
      });
    }
  });
}
