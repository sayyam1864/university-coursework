import 'package:flutter/material.dart';
import 'package:quiz_app/data/quiz_questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.providedAnswers});

  final List<String> providedAnswers;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < providedAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'provided_answer': providedAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numOfTotalQuestions = questions.length;
    final numOfCorrectQuestions = summaryData
        .where((data) => data['correct_answer'] == data['provided_answer'])
        .length;
    return SizedBox(
      child: Container(
        margin: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'You have answered $numOfCorrectQuestions out of $numOfTotalQuestions questions correctly!',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            SizedBox(height: 5),
            Column(
              children: summaryData.map((data) {
                return Row(
                  children: [
                    SizedBox(width: 20),
                    Text(
                      ((data['question_index'] as int) + 1).toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,    
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30),
                          Text(
                            data['question'] as String,
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Your answer: ${data['provided_answer']}',
                            style: TextStyle(
                              color:
                                  data['provided_answer'] ==
                                      data['correct_answer']
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'Correct answer: ${data['correct_answer']}',
                            style: TextStyle(color: Colors.green),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
            SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () {
                // Restart the quiz or navigate to start screen
              },
              icon: Icon(Icons.restart_alt),
              label: Text('Restart Quiz', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
