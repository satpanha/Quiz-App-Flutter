import 'package:flutter/material.dart';
import 'package:quiz/ui/screen/start_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StartScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}