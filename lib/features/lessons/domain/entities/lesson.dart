import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  final int id;
  final String title;
  final String? description;
  final double? progress;
  const Lesson({required this.id, required this.title, this.description, this.progress});

  @override
  List<Object?> get props => [id, title, description, progress];
}


