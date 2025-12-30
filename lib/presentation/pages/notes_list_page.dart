import 'package:flutter_core/flutter.dart';

import '../../domain/entities/note.dart';
import '../providers/note_list_provider.dart';

class NotesListPage extends StatefulWidget {
  const NotesListPage({super.key});

  @override
  State<NotesListPage> createState() => _NotesListPageState();
}

class _NotesListPageState extends State<NotesListPage> {
  late NoteListProvider _provider;

  @override
  void onMounted() {
    _provider = context.read<NoteListProvider>();
    _provider.loadNotes();
  }

  void _onSearchChanged(String query) {
    _provider.searchNotes(query);
  }

  void _onDeleteNote(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Note'),
        content: const Text('Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              _provider.deleteNote(id);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onNoteTapped(Note note) {
    context.push('/note/${note.id}');
  }

  void _onAddNote() {
    context.push('/note/new');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              final query = await showSearch(
                context: context,
                delegate: NoteSearchDelegate(provider: _provider),
              );
              if (query != null) {
                _onSearchChanged(query);
              }
            },
          ),
        ],
      ),
      body: Builder(
        builder: (context) {
          final state = context.watch<NoteListProvider>().state;

          if (state.status == .loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.filteredNotes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  const Icon(
                    Icons.note_alt_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.searchQuery.isEmpty
                        ? 'No notes yet'
                        : 'No notes found',
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  if (state.searchQuery.isEmpty) ...[
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: _onAddNote,
                      child: const Text('Create your first note'),
                    ),
                  ],
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const .all(8),
            itemCount: state.filteredNotes.length,
            itemBuilder: (context, index) {
              final note = state.filteredNotes[index];
              return NoteListItem(
                note: note,
                onTap: () => _onNoteTapped(note),
                onDelete: () => _onDeleteNote(note.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAddNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class NoteListItem extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteListItem({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const .symmetric(vertical: 4),
      child: ListTile(
        onTap: onTap,
        title: Text(
          note.title,
          maxLines: 1,
          overflow: .ellipsis,
          style: const TextStyle(fontWeight: .bold),
        ),
        subtitle: Column(
          crossAxisAlignment: .start,
          children: [
            const SizedBox(height: 4),
            Text(note.content, maxLines: 2, overflow: .ellipsis),
            if (note.category != null) ...[
              const SizedBox(height: 4),
              Container(
                padding: const .symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: .circular(4),
                ),
                child: Text(
                  note.category!,
                  style: const TextStyle(fontSize: 12, color: Colors.blue),
                ),
              ),
            ],
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}

class NoteSearchDelegate extends SearchDelegate {
  final NoteListProvider provider;

  NoteSearchDelegate({required this.provider});

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
          provider.searchNotes('');
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return const SizedBox.shrink();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const SizedBox.shrink();
  }
}
