import 'models.dart';

/// Scoring for the tasks with a single right answer: Complete the Words,
/// Build a Sentence and Listen and Repeat.
class ObjectiveScoring {
  const ObjectiveScoring._();

  /// Number of gaps whose missing letters were typed correctly.
  static int completeWordsCorrect(CompleteWordsItem item, List<String> typed) {
    var correct = 0;
    final gaps = item.gaps;
    for (var i = 0; i < gaps.length && i < typed.length; i++) {
      if (typed[i].trim().toLowerCase() == gaps[i].missing.toLowerCase()) {
        correct++;
      }
    }
    return correct;
  }

  static const _functionWords = {
    'a',
    'an',
    'the',
    'and',
    'or',
    'but',
    'of',
    'to',
    'in',
    'on',
    'at',
    'for',
    'with',
    'by',
    'from',
    'is',
    'are',
    'was',
    'were',
    'be',
    'been',
    'it',
    'its',
    'this',
    'that',
    'these',
    'those',
    'you',
    'your',
    'we',
    'our',
    'i',
    'my',
    'he',
    'she',
    'they',
    'their',
    'his',
    'her',
    'do',
    'does',
    'did',
    'can',
    'will',
    'would',
    'should',
    'please',
    'not',
    'no',
    'as',
    'if',
    'so',
    'there',
    'here',
    'have',
    'has',
    'had',
    'who',
    'which',
    'what',
    'all',
  };

  static List<String> words(String s) =>
      RegExp(r"[a-z0-9']+")
          .allMatches(s.toLowerCase().replaceAll('’', "'"))
          .map((m) => m.group(0)!)
          .toList();

  /// Listen and Repeat score on the 0–5 task scale, from the words the
  /// speech recognizer heard. The levels follow the published scoring
  /// guide in spirit: 5 exact, 4 meaning kept with small changes, 3 most
  /// content words, 2 large parts missing, 1 a few words, 0 nothing.
  static RepeatScore scoreRepeat(String target, String heard) {
    final t = words(target);
    final h = words(heard);
    if (h.isEmpty) return RepeatScore(0, t, const []);
    final matched = _lcs(t, h);
    final missing = <String>[];
    final matchedSet = List<bool>.filled(t.length, false);
    for (final i in matched) {
      matchedSet[i] = true;
    }
    for (var i = 0; i < t.length; i++) {
      if (!matchedSet[i]) missing.add(t[i]);
    }
    final content = [
      for (final w in t)
        if (!_functionWords.contains(w)) w,
    ];
    final missingContent = missing
        .where((w) => !_functionWords.contains(w))
        .length;
    final missingFunction = missing.length - missingContent;
    final contentRatio = content.isEmpty
        ? 1.0
        : (content.length - missingContent) / content.length;
    final extra = h.length - matched.length;

    int score;
    if (missing.isEmpty && extra == 0) {
      score = 5;
    } else if (missingContent <= 1 && missingFunction <= 2 && extra <= 2) {
      score = 4;
    } else if (contentRatio >= 0.6) {
      score = 3;
    } else if (contentRatio >= 0.3) {
      score = 2;
    } else {
      score = 1;
    }
    return RepeatScore(score, t, missing);
  }

  /// Indexes in [a] of a longest common subsequence with [b].
  static List<int> _lcs(List<String> a, List<String> b) {
    final n = a.length, m = b.length;
    final dp = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
    for (var i = n - 1; i >= 0; i--) {
      for (var j = m - 1; j >= 0; j--) {
        dp[i][j] = a[i] == b[j]
            ? dp[i + 1][j + 1] + 1
            : (dp[i + 1][j] >= dp[i][j + 1] ? dp[i + 1][j] : dp[i][j + 1]);
      }
    }
    final out = <int>[];
    var i = 0, j = 0;
    while (i < n && j < m) {
      if (a[i] == b[j]) {
        out.add(i);
        i++;
        j++;
      } else if (dp[i + 1][j] >= dp[i][j + 1]) {
        i++;
      } else {
        j++;
      }
    }
    return out;
  }
}

class RepeatScore {
  const RepeatScore(this.score, this.targetWords, this.missingWords);

  /// 0–5.
  final int score;
  final List<String> targetWords;
  final List<String> missingWords;
}
