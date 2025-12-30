import 'dart:convert';

import '../../domain/entities/note.dart';

class NoteModel {
  final String id;
  final String title;
  final String content;
  final String? category;
  final int createdAt;
  final int updatedAt;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    this.category,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NoteModel.fromEntity(Note entity) {
    return NoteModel(
      id: entity.id,
      title: entity.title,
      content: entity.content,
      category: entity.category,
      createdAt: entity.createdAt.millisecondsSinceEpoch,
      updatedAt: entity.updatedAt.millisecondsSinceEpoch,
    );
  }

  Note toEntity() {
    return Note(
      id: id,
      title: title,
      content: content,
      category: category,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
    );
  }

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      category: json['category'] as String?,
      createdAt: json['createdAt'] as int,
      updatedAt: json['updatedAt'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  static List<NoteModel> fromJsonList(String jsonString) {
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => NoteModel.fromJson(json)).toList();
  }

  static String toJsonList(List<NoteModel> models) {
    return json.encode(models.map((model) => model.toJson()).toList());
  }
}
