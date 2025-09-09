import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCiRxfBcIC2VVnxY9wapBkmiSyZ9K7HiHENA&s',
          width: 400,
        ),
        const SizedBox(
          height: 10,
        ),
        Text('Learn Flutter the Fun way',
            style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 39, 106, 161),
              fontSize: 26,
              fontWeight: FontWeight.bold,
            )),
        const SizedBox(
          height: 20,
        ),
        OutlinedButton.icon(
          onPressed: () {
            startQuiz();
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.arrow_right_alt),
          label: const Text("start quiz"),
        )
      ],
    ));
  }
}
