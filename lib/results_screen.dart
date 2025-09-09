import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/question_summery.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen(
      {required this.chosenAnswers, required this.startQuiz, super.key});

  final List<String> chosenAnswers;
  final void Function() startQuiz;

  List<Map<String, Object>> getSummeryData() {
    final List<Map<String, Object>> summery = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summery.add(
        {
          'question_index': i,
          'question': questions[i].text,
          'correct_answer': questions[i].answers[0],
          'user_answer': chosenAnswers[i],
        },
      );
    }

    return summery;
  }

  @override
  Widget build(BuildContext context) {
    final summeryData = getSummeryData();
    final numofTotalQuestion = questions.length;
    final numofCorrectQuestion = summeryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                style: GoogleFonts.lato(
                  // default style for entire text
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // default text color
                ),
                children: [
                  const TextSpan(text: 'You answered  '),
                  TextSpan(
                    text: '$numofCorrectQuestion',
                    style: const TextStyle(
                        color: Colors.green, fontSize: 20), // green number
                  ),
                  TextSpan(
                      text:
                          ' out of $numofTotalQuestion questions correctly!!'),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            QuestionSummery(summeryData),
            TextButton(
                onPressed: startQuiz,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white, // text color
                  backgroundColor: Colors.white30, // button background color
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('restart quiz'))
          ],
        ),
      ),
    );
  }
}
