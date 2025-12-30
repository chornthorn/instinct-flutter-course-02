import 'package:flutter_core/flutter.dart';

import '../domain/usecases/create_note.dart';
import '../domain/usecases/delete_note.dart';
import '../domain/usecases/get_all_notes.dart';
import '../domain/usecases/get_note_by_id.dart';
import '../domain/usecases/search_notes.dart';
import '../domain/usecases/update_note.dart';
import '../presentation/providers/note_detail_provider.dart';
import '../presentation/providers/note_list_provider.dart';

abstract class SharedDI {
  static List<SingleChildWidget> providers() => [
    Provider<GetAllNotesUseCase>(
      create: (context) => GetAllNotesUseCase(context.read()),
    ),
    Provider<SearchNotesUseCase>(
      create: (context) => SearchNotesUseCase(context.read()),
    ),
    Provider<DeleteNoteUseCase>(
      create: (context) => DeleteNoteUseCase(context.read()),
    ),
    Provider<GetNoteByIdUseCase>(
      create: (context) => GetNoteByIdUseCase(context.read()),
    ),
    Provider<CreateNoteUseCase>(
      create: (context) => CreateNoteUseCase(context.read()),
    ),
    Provider<UpdateNoteUseCase>(
      create: (context) => UpdateNoteUseCase(context.read()),
    ),
    StateNotifierProvider<NoteListProvider>(
      create: (context) => NoteListProvider(
        getAllNotesUseCase: context.read<GetAllNotesUseCase>(),
        searchNotesUseCase: context.read<SearchNotesUseCase>(),
        deleteNoteUseCase: context.read<DeleteNoteUseCase>(),
      ),
    ),
    StateNotifierProvider<NoteDetailProvider>(
      create: (context) => NoteDetailProvider(
        getNoteByIdUseCase: context.read<GetNoteByIdUseCase>(),
        createNoteUseCase: context.read<CreateNoteUseCase>(),
        updateNoteUseCase: context.read<UpdateNoteUseCase>(),
      ),
    ),
  ];
}
