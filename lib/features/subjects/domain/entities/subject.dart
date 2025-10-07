import 'package:equatable/equatable.dart';

class Subject extends Equatable {
  final int id;
  final String name;
  final String? description;
  final String? imageUrl;
  final double? progress;
  final String? difficulty;
  final Map<String, dynamic> customFields; // all additional keys from API

  const Subject({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
    this.progress,
    this.difficulty,
    this.customFields = const {},
  });

  @override
  List<Object?> get props => [id, name, description, imageUrl, progress, difficulty, customFields];
}


