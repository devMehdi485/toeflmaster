import 'package:material_ui/material_ui.dart';

/// Test material (passages, questions, answer options, transcripts, model
/// answers and the learner's own English) reads left to right, even in an
/// Arabic, Persian or Urdu interface. Interface text around it keeps the
/// interface direction.
class EnglishContent extends StatelessWidget {
  const EnglishContent({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Directionality(textDirection: TextDirection.ltr, child: child);
}
