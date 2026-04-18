import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notepad/models/todo_model.dart';
import 'package:notepad/pages/todo/todo_edit_dailog.dart';
import 'package:notepad/providers/todo_provider.dart';
import 'package:notepad/utils/app_style.dart';
import 'package:notepad/widgets/todo_item.dart';

class TodoListPage extends ConsumerWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final theme = Theme.of(context);

    // Split the data into two lists
    final pending = todos.where((t) => !t.isComplete).toList();
    final completed = todos.where((t) => t.isComplete).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppStyle.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // Change the Column children to this structure:
              children: [
                AppStyle.v16,
                _buildSectionHeader(context, 'To Be Completed'),
                AppStyle.v16,
                // Use ListView.builder with shrinkWrap instead of mapping or Expanded
                ListView.builder(
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(), // Let SingleChildScrollView handle it
                  itemCount: pending.length,
                  itemBuilder: (context, index) {
                    final todo = pending[index];
                    return TodoItem(
                      todo: todo,
                      onToggle: () =>
                          ref.read(todoProvider.notifier).toggleTodo(todo.id!),
                      onEdit: () => _showTodoDialog(context, ref, todo),
                      onDelete: () => _deleteTodo(context, ref, todo.id!),
                    );
                  },
                ),

                AppStyle.v24,

                _buildSectionHeader(context, 'Completed'),
                AppStyle.v16,
                // REMOVE the Expanded widget here
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: completed.length,
                  itemBuilder: (context, index) {
                    final todo = completed[index];
                    return TodoItem(
                      todo: todo,
                      onToggle: () =>
                          ref.read(todoProvider.notifier).toggleTodo(todo.id!),
                      onEdit: () => _showTodoDialog(context, ref, todo),
                      onDelete: () => _deleteTodo(context, ref, todo.id!),
                    );
                  },
                ),
                const SizedBox(height: 100),
              ],
            ),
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
                    ref.read(todoProvider.notifier).setSearchQuery(value),
                decoration: AppStyle.input(
                  context,
                  hint: 'Search tasks',
                  icon: Icons.search,
                ),
              ),
            ),
            AppStyle.h16,
            GestureDetector(
              onTap: () => _showTodoDialog(context, ref),
              child: Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                  boxShadow: AppStyle.card(context).boxShadow,
                ),
                child: const Icon(Icons.edit_outlined, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: AppStyle.subtitle(
        context,
      ).copyWith(color: Theme.of(context).hintColor, fontSize: 16),
    );
  }

  void _showTodoDialog(BuildContext context, WidgetRef ref, [Todo? todo]) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: Text(
          todo == null ? 'Add Todo' : 'Edit Todo',
          style: AppStyle.subtitle(context),
        ),
        content: TodoEditForm(
          initialTitle: todo?.title,
          onSave: (title) {
            if (todo == null) {
              ref.read(todoProvider.notifier).addTodo(title);
            } else {
              ref
                  .read(todoProvider.notifier)
                  .updateTodo(todo.copyWith(title: title));
            }
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _deleteTodo(BuildContext context, WidgetRef ref, int id) {
    ref.read(todoProvider.notifier).deleteTodo(id);
  }
}
