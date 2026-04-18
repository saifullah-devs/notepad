import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/todo_model.dart';
import '../services/database_service.dart';

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(() {
  return TodoNotifier();
});

class TodoNotifier extends Notifier<List<Todo>> {
  late final DatabaseService _dbService;
  List<Todo> _allTodos = []; // Master list to filter from
  String _searchQuery = '';

  @override
  List<Todo> build() {
    _dbService = DatabaseService.instance;
    Future.microtask(() => loadTodos());
    return [];
  }

  Future<void> loadTodos() async {
    _allTodos = await _dbService.getTodos();
    _applyFilter();
  }

  /// Sets the search query and refreshes the filtered list
  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilter();
  }

  void _applyFilter() {
    List<Todo> filteredList;
    if (_searchQuery.isEmpty) {
      filteredList = List.from(_allTodos);
    } else {
      filteredList = _allTodos
          .where((todo) => todo.title.toLowerCase().contains(_searchQuery))
          .toList();
    }
    filteredList.sort((a, b) => b.updateTime.compareTo(a.updateTime));
    state = filteredList;
  }

  Future<void> addTodo(String title) async {
    final now = DateTime.now();
    final todo = Todo(
      title: title,
      isComplete: false,
      createTime: now,
      updateTime: now,
    );
    await _dbService.insertTodo(todo);
    await loadTodos();
  }

  Future<void> updateTodo(Todo todo) async {
    final updatedTodo = todo.copyWith(updateTime: DateTime.now());
    await _dbService.updateTodo(updatedTodo);
    await loadTodos();
  }

  Future<void> toggleTodo(int id) async {
    final todo = _allTodos.firstWhere((t) => t.id == id);
    final updatedTodo = todo.copyWith(
      isComplete: !todo.isComplete,
      updateTime: DateTime.now(),
    );
    await _dbService.updateTodo(updatedTodo);
    await loadTodos();
  }

  Future<void> deleteTodo(int id) async {
    await _dbService.deleteTodo(id);
    await loadTodos();
  }

  String formattedDate(DateTime date) {
    return DateFormat.yMMMd().add_jm().format(date);
  }
}
