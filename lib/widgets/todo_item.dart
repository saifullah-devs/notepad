import 'package:flutter/material.dart';
import 'package:notepad/models/todo_model.dart';
import 'package:notepad/utils/app_style.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TodoItem({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDone = todo.isComplete;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onEdit,
        onLongPress: onDelete,
        child: AppStyle.cardWidget(
          context: context,
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              GestureDetector(
                onTap: onToggle,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDone ? Colors.transparent : theme.hintColor,
                      width: 2,
                    ),
                    color: isDone
                        ? theme.colorScheme.primary
                        : Colors.transparent,
                  ),
                  child: isDone
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : null,
                ),
              ),
              AppStyle.h16,
              Expanded(
                child: Text(
                  todo.title,
                  style: AppStyle.body(context).copyWith(
                    fontSize: 18,
                    color: isDone ? theme.hintColor : null,
                    decoration: isDone ? TextDecoration.lineThrough : null,
                    decorationColor: theme.hintColor,
                    fontFamily: 'Chalkboard SE',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
