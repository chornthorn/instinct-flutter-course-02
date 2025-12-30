import 'package:flutter_core/flutter.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/note.dart';
import '../../domain/usecases/create_note.dart';
import '../../domain/usecases/get_note_by_id.dart';
import '../../domain/usecases/update_note.dart';

enum NoteDetailStatus { initial, loading, saving, success, error }

@immutable
class NoteDetailState extends Equatable {
  final Note note;
  final NoteDetailStatus status;
  final String? errorMessage;
  final bool isNew;
  final bool hasChanges;

  const NoteDetailState({
    required this.note,
    this.status = .initial,
    this.errorMessage,
    this.isNew = false,
    this.hasChanges = false,
  });

  factory NoteDetailState.empty() {
    return NoteDetailState(note: .empty(), isNew: true);
  }

  factory NoteDetailState.initial(Note note) {
    return NoteDetailState(note: note);
  }

  factory NoteDetailState.loading() {
    return NoteDetailState(note: .empty(), status: .loading);
  }

  factory NoteDetailState.saving() {
    return NoteDetailState(note: .empty(), status: .saving);
  }

  factory NoteDetailState.success(Note note) {
    return NoteDetailState(note: note, status: .success);
  }

  factory NoteDetailState.error(String message) {
    return NoteDetailState(
      note: .empty(),
      status: .error,
      errorMessage: message,
    );
  }

  NoteDetailState withChanges({
    String? title,
    String? content,
    String? category,
  }) {
    return copyWith(
      note: note.copyWith(
        title: title ?? note.title,
        content: content ?? note.content,
        category: category ?? note.category,
      ),
      hasChanges: true,
    );
  }

  NoteDetailState copyWith({
    Note? note,
    NoteDetailStatus? status,
    String? errorMessage,
    bool? isNew,
    bool? hasChanges,
  }) {
    return NoteDetailState(
      note: note ?? this.note,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isNew: isNew ?? this.isNew,
      hasChanges: hasChanges ?? this.hasChanges,
    );
  }

  @override
  List<Object?> get props => [note, status, errorMessage, isNew, hasChanges];
}

class NoteDetailProvider extends StateNotifier<NoteDetailState> {
  final GetNoteByIdUseCase _getNoteByIdUseCase;
  final CreateNoteUseCase _createNoteUseCase;
  final UpdateNoteUseCase _updateNoteUseCase;
  final _uuid = const Uuid();

  NoteDetailProvider({
    required GetNoteByIdUseCase getNoteByIdUseCase,
    required CreateNoteUseCase createNoteUseCase,
    required UpdateNoteUseCase updateNoteUseCase,
  }) : _getNoteByIdUseCase = getNoteByIdUseCase,
       _createNoteUseCase = createNoteUseCase,
       _updateNoteUseCase = updateNoteUseCase,
       super(.empty());

  Future<void> loadNote(String id) async {
    if (id.isEmpty) {
      state = .empty();
      return;
    }

    state = .loading();

    try {
      final note = await _getNoteByIdUseCase(id);
      if (note != null) {
        state = .initial(note);
        return;
      } else {
        state = .error('Note not found');
      }
    } catch (e) {
      state = .error(e.toString());
    }
  }

  void updateTitle(String title) {
    state = state.withChanges(title: title);
  }

  void updateContent(String content) {
    state = state.withChanges(content: content);
  }

  void updateCategory(String? category) {
    state = state.withChanges(category: category);
  }

  Future<void> saveNote() async {
    if (state.note.title.trim().isEmpty) {
      state = .error('Title is required');
      return;
    }

    state = .saving();

    try {
      final now = DateTime.now();
      final note = state.note.copyWith(
        id: state.isNew ? _uuid.v4() : state.note.id,
        createdAt: state.isNew ? now : state.note.createdAt,
        updatedAt: now,
      );

      if (state.isNew) {
        await _createNoteUseCase(note);
      } else {
        await _updateNoteUseCase(note);
      }

      state = state.copyWith(
        note: note,
        status: .success,
        hasChanges: false,
        isNew: false,
      );
    } catch (e) {
      state = .error(e.toString());
    }
  }
}
