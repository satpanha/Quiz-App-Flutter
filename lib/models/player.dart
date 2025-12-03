import 'package:quiz/models/answer.dart';

class Player {
  final String id;
  final String name;
  List<Answer> answers;

  Player({required this.id, required this.name, List<Answer>? answers}) : answers = answers ?? [];

  void addAnswer(Answer answer) => answers.add(answer);
  
}
