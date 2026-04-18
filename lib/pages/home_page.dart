import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notepad/pages/settings/theme_page.dart';
import 'package:notepad/pages/todo/todo_list_page.dart';
import 'package:notepad/pages/notepad/note_list_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [const NoteListPage(), const TodoListPage()];
  final List<String> _titles = ['Notes', 'Todos'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'Theme') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ThemePage()),
                );
              } else if (value == 'Option 2') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Option 2 clicked')),
                );
              } else if (value == 'Option 3') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Option 3 clicked')),
                );
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'Theme',
                child: Text('Theme Settings'),
              ),
              const PopupMenuItem<String>(
                value: 'Option 2',
                child: Text('Option 2'),
              ),
              const PopupMenuItem<String>(
                value: 'Option 3',
                child: Text('Option 3'),
              ),
            ],
          ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Theme.of(context).colorScheme.primary,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Notes'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Todos'),
        ],
      ),
    );
  }
}
