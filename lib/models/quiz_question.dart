import 'package:wafika_tarshishi/data/questions.dart';
class QuizQuestion {
  final List<String> shuffledAnswers;
  final String text;
  final List<String> answers;
  final String correctAnswer;

  QuizQuestion({required this.answers, required this.text, required this.correctAnswer}) : shuffledAnswers = List.of(answers)..shuffle();
}
