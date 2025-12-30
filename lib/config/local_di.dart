import 'package:shared_preferences/shared_preferences.dart';

import '../data/datasources/note_data_source.dart';
import '../data/datasources/note_local_data_source.dart';
import '../data/repositories/note_repository_impl.dart';
import '../domain/repositories/note_repository.dart';

class LocalDI {
  static Future<SharedPreferences> provideSharedPrefs() async {
    return await SharedPreferences.getInstance();
  }

  static NoteDataSource provideNoteLocalDataSource(SharedPreferences prefs) {
    return SharedPrefsNoteLocalDataSource(prefs);
  }

  static NoteRepository provideNoteRepository(NoteDataSource dataSource) {
    return NoteRepositoryImpl(dataSource);
  }

  static Future<NoteRepository> provideRepository() async {
    final prefs = await provideSharedPrefs();
    final dataSource = provideNoteLocalDataSource(prefs);
    return provideNoteRepository(dataSource);
  }
}
