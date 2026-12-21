import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/rule_based_coach.dart';

const _discussion = WritingTask(
  id: 'w1',
  type: TaskType.academicDiscussion,
  level: 3,
  title: 'Transit',
  scenario: 'Class on public policy.',
  bullets: [],
  modelAnswer: 'MODEL',
  timeLimitSec: 600,
  minWords: 100,
  professor: DiscussionPost('Dr. Okafor', 'Should governments fund transit?'),
  studentPosts: [
    DiscussionPost('Hana', 'Transit first.'),
    DiscussionPost('Diego', 'Roads matter.'),
  ],
);

const _email = WritingTask(
  id: 'e1',
  type: TaskType.writeEmail,
  level: 2,
  title: 'Invite',
  scenario: 'Invite Sam to dinner.',
  bullets: [
    'Thank Sam for the help with the project.',
    'Give details about the dinner.',
    'Ask Sam about foods to avoid.',
  ],
  modelAnswer: 'MODEL',
  timeLimitSec: 420,
  minWords: 80,
);

const _strong =
    'I would argue that governments should prioritize public transportation, although Diego is right about rural roads. '
    'For example, rail lines move far more commuters per square meter than highway lanes do. '
    'In addition, new lanes often trigger induced demand, so congestion returns within a few years. '
    'However, rural regions still depend on roads, which means targeted maintenance remains necessary. '
    'Consequently, shifting commuters out of private cars lowers household costs and frees urban land for housing. '
    'In conclusion, transit infrastructure delivers more sustainable economic and environmental returns than widening highways for growing cities across the country today.';

void main() {
  const coach = RuleBasedCoach();

  test('a developed post scores higher than a short one', () {
    final strong = coach.evaluateWriting(_discussion, _strong);
    final weak = coach.evaluateWriting(
      _discussion,
      'buses are good. roads are good too. i like it.',
    );
    expect(strong.taskScore, greaterThan(weak.taskScore));
    expect(strong.taskScore, inInclusiveRange(1, 5));
  });

  test('a clean but very short post cannot score above 2', () {
    final f = const RuleBasedCoach().evaluateWriting(
      _discussion,
      'I agree with Hana. For example, my city built a tram and traffic fell.',
    );
    expect(f.taskScore, lessThanOrEqualTo(2));
  });

  test('a blank answer scores 0, as in the official guides', () {
    final f = coach.evaluateWriting(_discussion, '');
    expect(f.taskScore, 0);
    expect(f.improvements.length, 2);
  });

  test('always returns 1–3 strengths and 2–3 improvements', () {
    for (final text in [_strong, '', 'Short answer here with a few words.']) {
      final f = coach.evaluateWriting(_discussion, text);
      expect(f.strengths.length, inInclusiveRange(1, 3));
      expect(f.improvements.length, inInclusiveRange(2, 3));
    }
  });

  test('a discussion post that ignores classmates is asked to engage', () {
    final f = coach.evaluateWriting(
      _discussion,
      'I think transit matters. For example, trains are fast. They help people get to work quickly every day.',
    );
    expect(f.improvements.any((p) => p.title.contains('classmate')), isTrue);
  });

  test('emails are checked for greeting, closing and bullet coverage', () {
    final bare = coach.evaluateWriting(
      _email,
      'the dinner is on friday at seven at the italian place near campus and you should come.',
    );
    expect(
      bare.improvements.map((p) => p.blocker),
      contains(Blocker.socialConventions),
    );
    expect(bare.rubric.map((r) => r.criterion), contains('Social conventions'));

    final good = coach.evaluateWriting(
      _email,
      'Hi Sam,\n\nThank you so much for your help with the project. Your analysis saved us hours. '
      'We are having a dinner on Friday at 7 p.m. at Luigi\'s, next to the bookstore. '
      'Could you let me know if there are any foods you avoid? I want to tell the restaurant in advance.\n\nBest regards,\nAlex',
    );
    expect(good.taskScore, greaterThan(bare.taskScore));
  });

  test('uses the model answer as reformulation and marks the source', () {
    final f = coach.evaluateWriting(_discussion, _strong);
    expect(f.reformulation, 'MODEL');
    expect(f.source, FeedbackSource.rules);
  });

  test(
    'interview: short, hesitant answers raise time and fluency blockers',
    () {
      const set = InterviewSet(
        id: 'i',
        level: 2,
        title: 'T',
        scenario: 'S',
        questions: ['q1', 'q2', 'q3', 'q4'],
        modelAnswers: ['a', 'b', 'c', 'd'],
      );
      final f = coach.evaluateInterview(
        set,
        ['um I think uh it is good', 'uh um yes', 'I agree um', 'um no'],
        [10, 8, 9, 7],
      );
      final blockers = f.improvements.map((p) => p.blocker).toSet();
      expect(blockers, contains(Blocker.timeManagement));
      expect(f.reformulation, contains('a'));
    },
  );

  test('feedback survives a JSON round trip', () {
    final f = coach.evaluateWriting(_discussion, _strong);
    final back = CoachFeedback.fromJson(f.toJson());
    expect(back.taskScore, f.taskScore);
    expect(back.type, TaskType.academicDiscussion);
    expect(back.improvements.length, f.improvements.length);
  });

  test('text analysis counts words and detects repeated connectors', () {
    final a = TextAnalysis('Furthermore, A. Furthermore, B. Furthermore, C.');
    expect(a.wordCount, 6);
    expect(a.repeatedConnectors, contains('furthermore'));
  });
}
