import 'package:flutter_core/flutter.dart';

import '../providers/note_detail_provider.dart';

class NoteDetailPage extends StatefulWidget {
  final String noteId;

  const NoteDetailPage({super.key, required this.noteId});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  late NoteDetailProvider _provider;
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void onMounted() {
    _provider = context.read<NoteDetailProvider>();
    _provider.addListener(_onStateChanged);
    _provider.loadNote(widget.noteId);
  }

  @override
  void onUnmounted() {
    _provider.removeListener(_onStateChanged);
    _titleController.dispose();
    _contentController.dispose();
  }

  void _onStateChanged() {
    final state = _provider.state;

    if (state.status == .error && state.errorMessage != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
    }
  }

  void _onTitleChanged(String value) {
    _provider.updateTitle(value);
    _titleController.value = TextEditingValue(
      text: value,
      selection: _titleController.selection,
    );
  }

  void _onContentChanged(String value) {
    _provider.updateContent(value);
    _contentController.value = TextEditingValue(
      text: value,
      selection: _contentController.selection,
    );
  }

  void _onSave() async {
    await _provider.saveNote();
    if (_provider.state.status == .success && !_provider.state.isNew) {
      if (mounted) context.pop();
    }
  }

  void _onCategorySelected(String? category) {
    _provider.updateCategory(category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Builder(
          builder: (context) {
            final isNew = context.select(
              (NoteDetailProvider provider) => provider.state.isNew,
            );
            return Text(isNew ? 'Edit Note' : 'New Note');
          },
        ),
        actions: [IconButton(icon: const Icon(Icons.save), onPressed: _onSave)],
      ),
      body: Builder(
        builder: (context) {
          final state = context.select(
            (NoteDetailProvider provider) => provider.state,
          );

          if (state.status == .loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!state.isNew && state.note.id.isNotEmpty) {
            _titleController.text = state.note.title;
            _contentController.text = state.note.content;
          }

          return SingleChildScrollView(
            padding: const .all(16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                TextField(
                  controller: _titleController,
                  onChanged: _onTitleChanged,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                    filled: false,
                  ),
                  style: const TextStyle(fontSize: 20, fontWeight: .bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _contentController,
                  onChanged: _onContentChanged,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    border: OutlineInputBorder(),
                    filled: false,
                  ),
                  maxLines: null,
                  minLines: 5,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Category (optional)',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    _CategoryChip(
                      label: 'Personal',
                      isSelected: state.note.category == 'Personal',
                      onTap: () => _onCategorySelected(
                        state.note.category == 'Personal' ? null : 'Personal',
                      ),
                    ),
                    _CategoryChip(
                      label: 'Work',
                      isSelected: state.note.category == 'Work',
                      onTap: () => _onCategorySelected(
                        state.note.category == 'Work' ? null : 'Work',
                      ),
                    ),
                    _CategoryChip(
                      label: 'Ideas',
                      isSelected: state.note.category == 'Ideas',
                      onTap: () => _onCategorySelected(
                        state.note.category == 'Ideas' ? null : 'Ideas',
                      ),
                    ),
                  ],
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      backgroundColor: isSelected ? Colors.blue : Colors.grey[200],
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
    );
  }
}
