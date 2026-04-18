import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notepad/models/note_model.dart';
import 'package:notepad/providers/note_provider.dart';
import 'package:notepad/utils/app_style.dart'; // Ensure this points to your AppStyle file
import 'package:notepad/widgets/note_item.dart';
import 'note_edit_page.dart';

class NoteListPage extends ConsumerWidget {
  const NoteListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(noteProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppStyle.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppStyle.v8,
              Text(
                'Your Ideas',
                style: AppStyle.subtitle(
                  context,
                ).copyWith(color: theme.colorScheme.primary),
              ),
              AppStyle.v16,
              Expanded(
                child: notes.isEmpty
                    ? Center(
                        child: Text(
                          'No notes yet. Add your first note!',
                          style: AppStyle.body(
                            context,
                          ).copyWith(color: theme.hintColor),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 100),
                        itemCount: notes.length,
                        itemBuilder: (context, index) {
                          final note = notes[index];
                          return NoteItem(
                            note: note,
                            index: index,
                            onTap: () =>
                                _navigateToEditNote(context, ref, note),
                            onDelete: () => _deleteNote(context, ref, note.id!),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      /* --------------------------- BOTTOM SEARCH BAR -------------------------- */
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppStyle.padding),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: (value) =>
                    ref.read(noteProvider.notifier).setSearchQuery(value),
                decoration: AppStyle.input(
                  context,
                  hint: 'Search notes',
                  icon: Icons.search,
                ),
              ),
            ),
            AppStyle.h16,
            GestureDetector(
              onTap: () => _navigateToAddNote(context, ref),
              child: Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                  boxShadow: AppStyle.card(
                    context,
                  ).boxShadow, // Reusing your shadow
                ),
                child: const Icon(Icons.edit_outlined, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /* ------------------------------- LOGIC ---------------------------------- */
  void _navigateToAddNote(BuildContext context, WidgetRef ref) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const NoteEditPage()),
    );
    ref.read(noteProvider.notifier).loadNotes();
  }

  void _navigateToEditNote(
    BuildContext context,
    WidgetRef ref,
    Note note,
  ) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NoteEditPage(note: note)),
    );
    ref.read(noteProvider.notifier).loadNotes();
  }

  void _deleteNote(BuildContext context, WidgetRef ref, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Note', style: AppStyle.subtitle(context)),
        content: Text('Are you sure?', style: AppStyle.body(context)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(noteProvider.notifier).deleteNote(id);
              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }
}
