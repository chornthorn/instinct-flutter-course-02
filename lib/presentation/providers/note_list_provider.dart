import 'package:flutter_core/flutter.dart';

import '../../domain/entities/note.dart';
import '../../domain/usecases/delete_note.dart';
import '../../domain/usecases/get_all_notes.dart';
import '../../domain/usecases/search_notes.dart';

enum NoteListStatus { initial, loading, success, error }

@immutable
class NoteListState extends Equatable {
  final List<Note> notes;
  final List<Note> filteredNotes;
  final NoteListStatus status;
  final String? errorMessage;
  final String searchQuery;
  final String? selectedCategory;

  const NoteListState({
    this.notes = const [],
    this.filteredNotes = const [],
    this.status = .initial,
    this.errorMessage,
    this.searchQuery = '',
    this.selectedCategory,
  });

  factory NoteListState.initial() {
    return const NoteListState();
  }

  NoteListState loading() {
    return copyWith(status: .loading, errorMessage: null);
  }

  NoteListState success() {
    return copyWith(status: .success);
  }

  NoteListState error(String message) {
    return copyWith(status: .error, errorMessage: message);
  }

  NoteListState copyWith({
    List<Note>? notes,
    List<Note>? filteredNotes,
    NoteListStatus? status,
    String? errorMessage,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return NoteListState(
      notes: notes ?? this.notes,
      filteredNotes: filteredNotes ?? this.filteredNotes,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [
    notes,
    filteredNotes,
    status,
    errorMessage,
    searchQuery,
    selectedCategory,
  ];
}

class NoteListProvider extends StateNotifier<NoteListState> {
  final GetAllNotesUseCase _getAllNotesUseCase;
  final SearchNotesUseCase _searchNotesUseCase;
  final DeleteNoteUseCase _deleteNoteUseCase;

  NoteListProvider({
    required GetAllNotesUseCase getAllNotesUseCase,
    required SearchNotesUseCase searchNotesUseCase,
    required DeleteNoteUseCase deleteNoteUseCase,
  }) : _getAllNotesUseCase = getAllNotesUseCase,
       _searchNotesUseCase = searchNotesUseCase,
       _deleteNoteUseCase = deleteNoteUseCase,
       super(.initial());

  Future<void> loadNotes() async {
    state = state.loading();

    try {
      final notes = await _getAllNotesUseCase();
      state = state.copyWith(
        notes: notes,
        filteredNotes: notes,
        status: .success,
      );
    } catch (e) {
      state = state.error(e.toString());
    }
  }

  Future<void> searchNotes(String query) async {
    state = state.copyWith(searchQuery: query);

    if (query.isEmpty) {
      state = state.copyWith(filteredNotes: state.notes);
      return;
    }

    try {
      final results = await _searchNotesUseCase(query);
      state = state.copyWith(filteredNotes: results);
    } catch (e) {
      state = state.error(e.toString());
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await _deleteNoteUseCase(id);
      final updatedNotes = state.notes.where((n) => n.id != id).toList();
      final updatedFiltered = state.filteredNotes
          .where((n) => n.id != id)
          .toList();
      state = state.copyWith(
        notes: updatedNotes,
        filteredNotes: updatedFiltered,
      );
    } catch (e) {
      state = state.error(e.toString());
    }
  }

  void filterByCategory(String? category) {
    state = state.copyWith(selectedCategory: category);

    if (category == null) {
      if (state.searchQuery.isEmpty) {
        state = state.copyWith(filteredNotes: state.notes);
      } else {
        searchNotes(state.searchQuery);
      }
      return;
    }

    final filtered = state.notes
        .where((note) => note.category == category)
        .toList();
    state = state.copyWith(filteredNotes: filtered);
  }
}
