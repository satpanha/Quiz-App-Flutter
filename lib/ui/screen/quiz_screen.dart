import 'dart:async';
import 'package:flutter/material.dart';
import 'package:quiz/data/question.dart';
import 'package:quiz/ui/screen/result_screen.dart';
import '../widget/answer_button.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  String? selectedAnswer;
  late Timer countdownTimer;
  int remainingSeconds = 30;
  bool hasAnswered = false;
  int correctAnswersCount = 0;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    remainingSeconds = 30;
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (remainingSeconds > 0) {
          remainingSeconds--;
        } else {
          countdownTimer.cancel();
          moveToNextQuestion();
        }
      });
    });
  }

  void onAnswerSelected(String answer) {
    if (hasAnswered) return; // Ignore if already answered

    final question = quizQuestions[currentQuestionIndex];
    final isCorrect = answer == question.goodChoice;

    setState(() {
      selectedAnswer = answer;
      hasAnswered = true;

      if (isCorrect) correctAnswersCount++;
    });

    countdownTimer.cancel();

    // Future.delayed(const Duration(seconds: 1), () {
    //   moveToNextQuestion();
    // });

    moveToNextQuestion();
  }

  void moveToNextQuestion() {
    if (currentQuestionIndex < quizQuestions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = null;
        hasAnswered = false;
      });
      startTimer();
    } else {
      countdownTimer.cancel();
      navigateToResults();
    }
  }

  void navigateToResults() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (ctx) => ResultScreen(
          correctAnswersCount: correctAnswersCount,
          totalQuestions: quizQuestions.length,
        ),
      ),
    );
  }

  Color getButtonColor(String choice) {
    if (!hasAnswered) return Colors.white;

    final question = quizQuestions[currentQuestionIndex];
    final isCorrectAnswer = choice == question.goodChoice;
    final isSelectedAnswer = choice == selectedAnswer;

    if (isSelectedAnswer && isCorrectAnswer) return Colors.green;
    if (isSelectedAnswer && !isCorrectAnswer) return Colors.red;
    if (isSelectedAnswer && !isCorrectAnswer) return Colors.green;

    return Colors.white;
  }

  @override
  void dispose() {
    countdownTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = quizQuestions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Question ${currentQuestionIndex + 1}/${quizQuestions.length}',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Timer display
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: remainingSeconds <= 5 ? Colors.red : Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Time: ${remainingSeconds}s',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: remainingSeconds <= 5 ? Colors.white : Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            Text(
              question.title,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Answer buttons
            Expanded(
              child: ListView.separated(
                itemCount: question.choices.length,
                separatorBuilder: (ctx, index) => const SizedBox(height: 12),
                itemBuilder: (ctx, index) {
                  final choice = question.choices[index];
                  return AnswerButton(
                    text: choice,
                    backgroundColor: getButtonColor(choice),
                    onPressed: () => onAnswerSelected(choice),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
