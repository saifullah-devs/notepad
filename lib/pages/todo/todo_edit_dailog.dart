import 'package:flutter/material.dart';
import 'package:notepad/utils/app_style.dart';

class TodoEditForm extends StatefulWidget {
  final String? initialTitle;
  final ValueChanged<String> onSave;

  const TodoEditForm({this.initialTitle, required this.onSave, super.key});

  @override
  State<TodoEditForm> createState() => _TodoEditFormState();
}

class _TodoEditFormState extends State<TodoEditForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialTitle != null) {
      _titleController.text = widget.initialTitle!;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              autofocus: true,
              decoration: AppStyle.input(
                context,
                label: 'Todo Title',
                hint: 'Enter note content...',
                borderSide: BorderSide(color: Colors.blue, width: 2),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.onSave(_titleController.text);
                }
              },
              child: Text(
                widget.initialTitle == null ? 'Add Todo' : 'Update Todo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
