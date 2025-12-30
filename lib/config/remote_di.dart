import 'package:http/http.dart' as http;

import '../data/datasources/note_data_source.dart';
import '../data/datasources/note_remote_data_source.dart';
import '../data/repositories/note_repository_impl.dart';
import '../domain/repositories/note_repository.dart';

class RemoteDI {
  static const String baseUrl = 'https://api.example.com';

  static http.Client provideHttpClient() {
    return http.Client();
  }

  static NoteDataSource provideNoteRemoteDataSource(
    http.Client client, {
    String? baseUrl,
  }) {
    return ApiNoteRemoteDataSource(
      client,
      baseUrl: baseUrl ?? RemoteDI.baseUrl,
    );
  }

  static NoteRepository provideNoteRepository(NoteDataSource dataSource) {
    return NoteRepositoryImpl(dataSource);
  }

  static NoteRepository provideRepository({String? baseUrl}) {
    final client = provideHttpClient();
    final dataSource = provideNoteRemoteDataSource(client, baseUrl: baseUrl);
    return provideNoteRepository(dataSource);
  }
}
