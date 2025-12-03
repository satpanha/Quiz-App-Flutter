import 'package:quiz/models/question.dart';

final List<Question> quizQuestions = [
  Question(
    id: 'q1',
    title: 'Who is the best teacher?',
    choices: ['Him', 'Ronan', 'Sokan', 'Panha The Great'],
    goodChoice: 'Ronan',
  ),
  Question(
    id: 'q2',
    title: 'What is the best color?',
    choices: ['Blue', 'Red', 'Green', 'Yellow'],
    goodChoice: 'Blue',
  ),
  Question(
    id: 'q3',
    title: 'What is 2 + 2?',
    choices: ['3', '4', '5', '22'],
    goodChoice: '4',
  ),
  Question(
    id: 'q4',
    title: 'What is the capital of France?',
    choices: ['Berlin', 'Madrid', 'Paris', 'Rome'],
    goodChoice: 'Paris',
  ),
  Question(
    id: 'q5',
    title: 'Which planet is known as the Red Planet?',
    choices: ['Earth', 'Mars', 'Jupiter', 'Venus'],
    goodChoice: 'Mars',
  ),

];