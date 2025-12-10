import 'package:flutter/material.dart';
import 'package:wafika_tarshishi/widgets/answered.dart';
import '../models/quiz_question.dart';
import 'package:wafika_tarshishi/models/quiz_question.dart';

class QuestionItem extends StatelessWidget {
  final int questionIndex;
  final QuizQuestion question;
  final Function(int, String) onSelectAnswer;
 final Map<String,String> mappingQuestion={
 "Which function is responsible for starting a Flutter app?":"startApp() runApp(), run(), runFlutter()",
 "Flutter uses which language?":"Dart, Java, Kotlin, Swift"

 };
  const QuestionItem({
    super.key,
    required this.questionIndex,
    required this.question,
    required this.onSelectAnswer,
  });

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questionIndex;
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        children: [
          Text(
            question.text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),
          ...currentQuestion.map((answers) {
            return AnsweredButtons(
              text: answers.text,
              onTap: () {
                onSelectAnswer(questionIndex, answers.text);
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}
