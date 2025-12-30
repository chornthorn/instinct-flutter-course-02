import 'package:flutter_core/flutter.dart';

class Note extends Equatable {
  final String id;
  final String title;
  final String content;
  final String? category;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    this.category,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Note.empty() {
    return Note(
      id: '',
      title: '',
      content: '',
      category: null,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Note copyWith({
    String? id,
    String? title,
    String? content,
    String? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    content,
    category,
    createdAt,
    updatedAt,
  ];
}
