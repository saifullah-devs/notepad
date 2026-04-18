import 'package:flutter/material.dart';
import 'package:notepad/models/note_model.dart';
import 'package:notepad/utils/app_style.dart';

class NoteItem extends StatelessWidget {
  final Note note;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteItem({
    super.key,
    required this.note,
    required this.index,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final String displayKey = note.title.trim().isNotEmpty
        ? note.title
        : (note.body.trim().isNotEmpty ? note.body : 'Untitled Note');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        onLongPress: onDelete,
        borderRadius: BorderRadius.circular(AppStyle.radius),
        child: AppStyle.cardWidget(
          context: context,
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: AppStyle.getTileColor(context, index),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              AppStyle.h16,
              Expanded(
                child: Text(
                  displayKey,
                  style: AppStyle.subtitle(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
