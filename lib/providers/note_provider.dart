import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/note_model.dart';
import '../services/database_service.dart';

final noteProvider = NotifierProvider<NoteNotifier, List<Note>>(() {
  return NoteNotifier();
});

class NoteNotifier extends Notifier<List<Note>> {
  late final DatabaseService _dbService;

  List<Note> _allNotes = [];
  String _searchQuery = '';

  @override
  List<Note> build() {
    _dbService = DatabaseService.instance;
    Future.microtask(() => loadNotes());
    return [];
  }

  Future<void> loadNotes() async {
    final notes = await _dbService.getNotes();
    _allNotes = notes;
    _applyFilter();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilter();
  }

  void _applyFilter() {
    List<Note> filteredList;

    if (_searchQuery.isEmpty) {
      filteredList = List.from(_allNotes);
    } else {
      filteredList = _allNotes.where((note) {
        final titleMatch = note.title.toLowerCase().contains(_searchQuery);
        final bodyMatch = note.body.toLowerCase().contains(_searchQuery);
        return titleMatch || bodyMatch;
      }).toList();
    }

    filteredList.sort((a, b) => b.updateTime.compareTo(a.updateTime));

    state = filteredList;
  }

  Future<void> addNote(String title, String body) async {
    final now = DateTime.now();
    final note = Note(
      title: title,
      body: body,
      createTime: now,
      updateTime: now,
    );
    await _dbService.insertNote(note);
    await loadNotes();
  }

  Future<void> updateNote(Note note) async {
    final updatedNote = note.copyWith(updateTime: DateTime.now());
    await _dbService.updateNote(updatedNote);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _dbService.deleteNote(id);

    await loadNotes();
  }
}
