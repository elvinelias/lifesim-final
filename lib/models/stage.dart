import 'choice.dart';

class Stage {
  final String title;
  final String prompt;
  final String insuranceTipTitle;
  final String insuranceTipBody;
  final List<Choice> choices;

  const Stage({
    required this.title,
    required this.prompt,
    required this.insuranceTipTitle,
    required this.insuranceTipBody,
    required this.choices,
  });
}
