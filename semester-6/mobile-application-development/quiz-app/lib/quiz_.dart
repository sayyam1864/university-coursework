import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/results_screen.dart';

import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/data/quiz_questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  Widget? activeScreen;
  final List<String> selectedAnswers = [];

  void selectAnswer(String answer) {
    setState(() {
      selectedAnswers.add(answer);
    });
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = ResultsScreen(providedAnswers: selectedAnswers);
      });
    }
  }

  void switchScreen() {
    setState(() {
      activeScreen = QuestionsScreen(onSelectAnswer: selectAnswer);
    });
  }

  @override
  void initState() {
    activeScreen = StartScreen(switchScreen);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily: GoogleFonts.aBeeZee().fontFamily,
      ),
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 163, 12, 189),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 118, 14, 183),
          title: Text('Quiz App'),
        ),
        body: activeScreen,
      ),
    );
  }
}
