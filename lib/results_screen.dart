import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary.dart';
import 'package:quiz_app/start_screen.dart';

class ResultsScreen  extends StatelessWidget{
  const ResultsScreen({
    super.key, 
    required this.chosenAnswer,
    required this.onRestart,
    required this.onStart,
  });

  final List<String> chosenAnswer;
  final void Function() onRestart;
  final void Function() onStart;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for( var i = 0; i < chosenAnswer.length; i ++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswer[i]
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectAnswers = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You answered $numCorrectAnswers out $numTotalQuestions questions correctly!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),),
            const SizedBox(height: 30,),
            QuestionsSummary(summaryData),
            const SizedBox(height: 30,),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onRestart,
                  icon: const Icon(
                    Icons.refresh,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'Restart Quiz!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    ), 
                  // child: const Text('Restart Quiz'),
                ),
                
                
                TextButton.icon(
                  onPressed: onStart,
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'Quit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  )
                  ),
              ],
            ),         
          ],
        ),
      ),
    );
  }
}

