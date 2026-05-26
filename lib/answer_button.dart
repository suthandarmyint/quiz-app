import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget{
  const AnswerButton ({
    super.key,
    required this.answerText, 
    required this.onTap,
    required this.isSelected,
    required this.isCorrect,
    required this.isAnswerChecked,
  });

  final String answerText;
  final void Function() onTap;
  final bool isSelected;
  final bool isCorrect;
  final bool isAnswerChecked;

  @override
  Widget build(BuildContext context) {
    Color buttonColor;

    if (isAnswerChecked) {
      if (isCorrect) {
        buttonColor = Colors.green;
      } else if (isSelected && !isCorrect) {
        buttonColor = Colors.red;
      }else {
        buttonColor = const Color.fromARGB(255, 202, 147, 235);
      }
      
      }else {
        buttonColor = isSelected
          ? const Color.fromARGB(255, 127, 3, 172)
          : const Color.fromARGB(255, 202, 147, 235);
      }

   return ElevatedButton(
    onPressed: onTap,
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 40,
      ),
      backgroundColor: buttonColor,
       
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
    ),
    child: Text(
      answerText,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 16),
      ),
    );
  }
}