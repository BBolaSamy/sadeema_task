import 'package:equatable/equatable.dart';

class Question extends Equatable {
  final int id;
  final String text;
  final String? imageUrl;
  final List<Choice> choices;
  final String? explanation;
  const Question({required this.id, required this.text, this.imageUrl, required this.choices, this.explanation});

  @override
  List<Object?> get props => [id, text, imageUrl, choices, explanation];
}

class Choice extends Equatable {
  final int id;
  final String text;
  final bool isCorrect; // Not exposed to UI; used after submit and for highlight
  const Choice({required this.id, required this.text, required this.isCorrect});
  @override
  List<Object?> get props => [id, text, isCorrect];
}


