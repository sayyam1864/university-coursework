import 'package:flutter/material.dart';
import 'package:lab_assignment_3/data/quiz_questions.dart';

class QuizQuestions extends StatefulWidget {
  const QuizQuestions({super.key});

  @override
  State<QuizQuestions> createState() => _QuizQuestionsState();
}

class _QuizQuestionsState extends State<QuizQuestions> {
  final currentQuestion = questions[0];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(height:50),
        
            Text(
              currentQuestion.text,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
        
            SizedBox(height:20),

            ...currentQuestion.answers.map((answer){
              return Column(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(answer),
                  ),
                  SizedBox(height:10),
                ],
              );
            })
          ],
        ),
      ),
    );
  }
}