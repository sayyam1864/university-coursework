import 'package:flutter/material.dart';

class QuizApp extends StatefulWidget {
  final VoidCallback startQuiz;

  const QuizApp({super.key, required this.startQuiz});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 77, 39, 141),
        title: const Center(
          child: Text('Quiz App', style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const SizedBox(height: 20),
          Center(
            child: Image.asset(
              'quiz.jpg',
              width: 400,
              height: 400,
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: widget.startQuiz,
            label: const Text('Start', style: TextStyle(color: Colors.white)),
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          )
        ],
      ),
    );
  }
}
