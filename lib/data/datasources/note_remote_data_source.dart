import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/note_model.dart';
import 'note_data_source.dart';

class ApiNoteRemoteDataSource implements NoteDataSource {
  final http.Client client;
  final String baseUrl;

  ApiNoteRemoteDataSource(this.client, {required this.baseUrl});

  Uri _buildUri(String endpoint, [Map<String, String>? params]) {
    final uri = Uri.parse('$baseUrl/$endpoint');
    if (params != null) {
      return Uri(queryParameters: params).resolveUri(uri);
    }
    return uri;
  }

  NoteModel _parseNote(Map<String, dynamic> json) {
    return NoteModel.fromJson(json);
  }

  @override
  Future<void> createNote(NoteModel note) async {
    final response = await client.post(
      _buildUri('notes'),
      body: note.toJson(),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create note');
    }
  }

  @override
  Future<void> deleteNote(String id) async {
    final response = await client.delete(_buildUri('notes/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete note');
    }
  }

  @override
  Future<List<NoteModel>> getAllNotes() async {
    final response = await client.get(_buildUri('notes'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = _parseJsonList(response.body);
      return jsonList.map((json) => _parseNote(json)).toList();
    }
    throw Exception('Failed to load notes');
  }

  @override
  Future<NoteModel?> getNoteById(String id) async {
    final response = await client.get(_buildUri('notes/$id'));
    if (response.statusCode == 200) {
      return _parseNote(_parseJson(response.body));
    }
    if (response.statusCode == 404) {
      return null;
    }
    throw Exception('Failed to load note');
  }

  @override
  Future<void> updateNote(NoteModel note) async {
    final response = await client.put(
      _buildUri('notes/${note.id}'),
      body: note.toJson(),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update note');
    }
  }

  Map<String, dynamic> _parseJson(String body) {
    return jsonDecode(body) as Map<String, dynamic>;
  }

  List<dynamic> _parseJsonList(String body) {
    return jsonDecode(body) as List<dynamic>;
  }
}
