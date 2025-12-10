import 'package:flutter/material.dart';
import 'package:wafika_tarshishi/screens/questions_screen.dart';
import 'package:wafika_tarshishi/screens/result_screen.dart';
import 'data/questions.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  // selectedAnswers is initially filled with empty strings indicating that the question is not yet answered.
  List<String> selectedAnswers = List.filled(questions.length, "");
  String ActiveScreen = "question-screen";

  String activeScreenName = "questions-screen";
    int score;

  int get numberofanswers(int n) {
    score[questions]=(score[questions]??0)+1;

  }
  void _submit() {
    setState(() {
      activeScreenName = "result-screen";
    });
  }

  void _restart() {
    setState(() {
      selectedAnswers = List.filled(questions.length, "");
      activeScreenName = 'questions-screen';
    });
  }

  void _selectAnswe(int index, String answer) {}

  @override
  Widget build(BuildContext context) {
    Widget? activeScreen;
    if (activeScreenName == "question-screen") {
      activeScreen = QuestionsScreen(
        onSelectAnswer: _selectAnswe,
        onSubmit: _submit,
      );
    }
    else activeScreen=ResultScreen(onRestart: _restart, score: score)
    return Scaffold(backgroundColor: Colors.green, body: activeScreen);
  }
}
