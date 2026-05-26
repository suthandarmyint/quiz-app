import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget{
  const QuestionsScreen({
    super.key, 
    required this.onSelectAnswer
  });

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionScreenState();
  }
}

class _QuestionScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;
  String? selectedAnswer;
  List<String> shuffledAnswers = [];
  bool isAnswerChecked = false;

  @override
  void initState() {
    super.initState();
    _setupShuffledAnswers();
  }

  void _setupShuffledAnswers() { 
    setState(() {
      shuffledAnswers = questions[currentQuestionIndex].getShuffledAnswers();
    });
  }

  void answerQuestion (String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      currentQuestionIndex++;
      this.selectedAnswer = null;
      isAnswerChecked = false;
      if(currentQuestionIndex < questions.length) {
        _setupShuffledAnswers();
      }
    });
  }


  // void checkAnswer() {
  //   setState(() {
  //     isAnswerChecked = true;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final currentQuestion =  questions[currentQuestionIndex];
    final String correctAnswer = currentQuestion.answers[0];
    
    return SizedBox(
      width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                currentQuestion.text,
                style: GoogleFonts.ubuntu(
                  color: const Color.fromARGB(255, 201, 153, 251),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                
                children: [
                  ...shuffledAnswers.map((answer) {
                    final isSelected = selectedAnswer == answer;
                    final isCorrect = answer == correctAnswer;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AnswerButton(
                        answerText: answer,
                        isSelected: isSelected,
                        isCorrect: isCorrect,
                        isAnswerChecked: isAnswerChecked,
                        onTap: isAnswerChecked
                          ? () {}
                          : () {
                            setState(() {
                              selectedAnswer = answer;
                            });
                          },
                      ),
                    );
                  }),

                  const SizedBox(height: 30,),

                  if (isAnswerChecked) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            selectedAnswer == correctAnswer
                              ? Icons.check_circle
                              : Icons.cancel,
                            color: selectedAnswer == correctAnswer
                              ? Colors.green
                              : Colors.red,
                          ),
                          const SizedBox(width: 8,),
                          Text(
                            selectedAnswer == correctAnswer
                            ? 'Correct!'
                            : 'Incorrect',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: selectedAnswer == correctAnswer
                              ? Colors.green
                              : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  ElevatedButton(
                    onPressed: selectedAnswer == null
                    ? null
                    : () {
                      if (isAnswerChecked) {
                        answerQuestion(selectedAnswer!);
                      } else {
                        setState(() {
                          isAnswerChecked = true;
                        });
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isAnswerChecked
                        ? Colors.green
                        : const Color.fromARGB(255, 127, 3, 172),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: const Color.fromARGB(255, 202, 147, 235),
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      isAnswerChecked
                        ? 'Continue'
                        : 'Check',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ), 
    );
  }
}