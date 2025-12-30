import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_data_source.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteDataSource dataSource;

  NoteRepositoryImpl(this.dataSource);

  @override
  Future<void> createNote(Note note) async {
    final model = NoteModel.fromEntity(note);
    await dataSource.createNote(model);
  }

  @override
  Future<void> deleteNote(String id) async {
    await dataSource.deleteNote(id);
  }

  @override
  Future<List<Note>> getAllNotes() async {
    final models = await dataSource.getAllNotes();
    return models.map((model) => model.toEntity()).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  @override
  Future<Note?> getNoteById(String id) async {
    final model = await dataSource.getNoteById(id);
    return model?.toEntity();
  }

  @override
  Future<List<Note>> searchNotes(String query) async {
    final allNotes = await getAllNotes();
    final lowerQuery = query.toLowerCase();
    return allNotes.where((note) {
      return note.title.toLowerCase().contains(lowerQuery) ||
          note.content.toLowerCase().contains(lowerQuery) ||
          (note.category?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  @override
  Future<List<String>> getAllCategories() async {
    final allNotes = await getAllNotes();
    final categories = allNotes
        .where((note) => note.category != null && note.category!.isNotEmpty)
        .map((note) => note.category!)
        .toSet()
        .toList();
    return categories..sort();
  }

  @override
  Future<void> updateNote(Note note) async {
    final updatedNote = note.copyWith(updatedAt: DateTime.now());
    final model = NoteModel.fromEntity(updatedNote);
    await dataSource.updateNote(model);
  }
}
