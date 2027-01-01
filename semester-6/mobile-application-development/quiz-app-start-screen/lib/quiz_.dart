import 'package:flutter/material.dart';
import 'package:lab_assignment_3/questions_.dart';
import 'package:lab_assignment_3/start_screen.dart';

class QuizMaterial extends StatefulWidget {
  const QuizMaterial({super.key});

  @override
  State<QuizMaterial> createState() => _QuizMaterialState();
}

class _QuizMaterialState extends State<QuizMaterial> {

  late Widget currentScreen;

  @override
  void initState() {
    super.initState();
    currentScreen = QuizApp(startQuiz: goToQuestions);
  }

  void goToQuestions() {
    setState(() {
      currentScreen = const QuizQuestions();
    });
  }

  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    theme: ThemeData(
      primarySwatch: Colors.purple,
      scaffoldBackgroundColor: const Color.fromARGB(255, 71, 41, 124),
    ),
    debugShowCheckedModeBanner: false,
    home: currentScreen,
  );
}

}
