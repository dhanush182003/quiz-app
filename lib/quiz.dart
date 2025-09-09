import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  final List<String> selectedAnswers = [];
  Widget? activescreen;
  @override
  void initState() {
    activescreen = StartScreen(switchScreen);
    super.initState();
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activescreen = ResultScreen(
          chosenAnswers: selectedAnswers,
          startQuiz: restartQuiz,
        );
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers.clear(); // clear previous answers
      activescreen = StartScreen(switchScreen); // or switchScreen() directly
    });
  }

  void switchScreen() {
    setState(() {
      activescreen = QuestionScreen(onSelectAnswer: chooseAnswer);
    });
  }

  @override
  Widget build(context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            body: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
            colors: [
              Color.fromARGB(173, 0, 46, 131),
              Color.fromARGB(255, 6, 29, 70),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )),
          child: activescreen,
        )));
  }
}
