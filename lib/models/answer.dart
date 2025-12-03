import 'package:quiz/models/question.dart';

class Answer {
  final String id;
  final String answerChoice;
  final String questionId;

  Answer({ required this.id, required this.answerChoice, required this.questionId });

  bool isGood(Question question) => answerChoice == question.goodChoice;

}
