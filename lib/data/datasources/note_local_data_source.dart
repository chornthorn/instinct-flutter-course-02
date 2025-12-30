import 'package:shared_preferences/shared_preferences.dart';

import '../models/note_model.dart';
import 'note_data_source.dart';

class SharedPrefsNoteLocalDataSource implements NoteDataSource {
  static const String _notesKey = 'notes';
  final SharedPreferences prefs;

  SharedPrefsNoteLocalDataSource(this.prefs);

  List<NoteModel> _getNotesList() {
    final jsonString = prefs.getString(_notesKey) ?? '[]';
    return NoteModel.fromJsonList(jsonString);
  }

  Future<void> _saveNotesList(List<NoteModel> notes) async {
    final jsonString = NoteModel.toJsonList(notes);
    await prefs.setString(_notesKey, jsonString);
  }

  @override
  Future<void> createNote(NoteModel note) async {
    final notes = _getNotesList()..add(note);
    await _saveNotesList(notes);
  }

  @override
  Future<void> deleteNote(String id) async {
    final notes = _getNotesList()..removeWhere((note) => note.id == id);
    await _saveNotesList(notes);
  }

  @override
  Future<List<NoteModel>> getAllNotes() async {
    return _getNotesList();
  }

  @override
  Future<NoteModel?> getNoteById(String id) async {
    final notes = _getNotesList();
    try {
      return notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> updateNote(NoteModel note) async {
    final notes = _getNotesList();
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      notes[index] = note;
      await _saveNotesList(notes);
    }
  }
}
