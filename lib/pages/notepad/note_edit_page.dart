import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notepad/models/note_model.dart';
import 'package:notepad/providers/note_provider.dart';
import 'package:notepad/utils/app_style.dart';

class NoteEditPage extends ConsumerStatefulWidget {
  final Note? note;

  const NoteEditPage({this.note, super.key});

  @override
  ConsumerState<NoteEditPage> createState() => _NoteEditPageState();
}

class _NoteEditPageState extends ConsumerState<NoteEditPage> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  // Track if changes were made to avoid redundant DB writes
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _bodyController.text = widget.note!.body;
    }

    // Listen for changes
    _titleController.addListener(_markChanged);
    _bodyController.addListener(_markChanged);
  }

  void _markChanged() => _hasChanges = true;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  /// Industrial Standard: Centralized Save Logic
  Future<void> _handleSave() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    // Don't save if everything is empty or no changes made
    if ((title.isEmpty && body.isEmpty) || !_hasChanges) return;

    if (widget.note == null) {
      await ref.read(noteProvider.notifier).addNote(title, body);
    } else {
      final updatedNote = widget.note!.copyWith(
        title: title,
        body: body,
        updateTime: DateTime.now(),
      );
      await ref.read(noteProvider.notifier).updateNote(updatedNote);
    }
    _hasChanges = false; // Reset change tracker after save
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          await _handleSave();
        }
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          elevation: 0,
          title: Text(
            widget.note == null ? 'New Idea' : 'Edit Note',
            style: AppStyle.subtitle(
              context,
            ).copyWith(fontWeight: FontWeight.bold),
          ),
          actions: [
            if (widget.note != null)
              IconButton(
                tooltip: 'Delete Note',
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () => _confirmDelete(context),
              ),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                tooltip: 'Save Note',
                icon: const Icon(Icons.check),
                onPressed: () async {
                  await _handleSave();
                  if (mounted) Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // Title Input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: TextField(
                controller: _titleController,
                style: AppStyle.subtitle(
                  context,
                ).copyWith(fontSize: 22, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  hintText: 'Title',
                  border: InputBorder.none,
                  filled: true,
                  fillColor: Theme.of(
                    context,
                  ).colorScheme.surface.withValues(alpha: 0.5),
                  hintStyle: TextStyle(
                    color: Theme.of(context).hintColor.withValues(alpha: 0.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
                maxLines: 1,
                textInputAction: TextInputAction.next,
              ),
            ),
            const Divider(height: 1, indent: 20, endIndent: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _bodyController,
                  style: AppStyle.body(
                    context,
                  ).copyWith(fontSize: 18, height: 1.5),
                  decoration: InputDecoration(
                    hintText: 'Start typing...',
                    border: InputBorder.none,
                    filled: true,
                    fillColor: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(alpha: 0.5),
                    hintStyle: TextStyle(
                      color: Theme.of(context).hintColor.withValues(alpha: 0.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('Delete this note?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(noteProvider.notifier).deleteNote(widget.note!.id!);
      if (mounted) {
        _hasChanges = false;
        Navigator.pop(context);
      }
    }
  }
}
