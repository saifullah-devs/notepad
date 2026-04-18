import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/todo_model.dart';
import '../models/note_model.dart';

class DatabaseService {
  static const _databaseName = "TodoNoteDatabase.db";
  static const _databaseVersion = 1;

  static const todoTable = 'todos';
  static const noteTable = 'notes';

  DatabaseService._privateConstructor();
  static final DatabaseService instance = DatabaseService._privateConstructor();

  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $todoTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        isComplete INTEGER NOT NULL,
        createTime TEXT NOT NULL,
        updateTime TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $noteTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        createTime TEXT NOT NULL,
        updateTime TEXT NOT NULL
      )
    ''');
  }

  // Todo CRUD operations
  Future<int> insertTodo(Todo todo) async {
    Database db = await database;
    return await db.insert(todoTable, todo.toMap());
  }

  Future<List<Todo>> getTodos() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(todoTable);
    return List.generate(maps.length, (i) => Todo.fromMap(maps[i]));
  }

  Future<int> updateTodo(Todo todo) async {
    Database db = await database;
    return await db.update(
      todoTable,
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  Future<int> deleteTodo(int id) async {
    Database db = await database;
    return await db.delete(todoTable, where: 'id = ?', whereArgs: [id]);
  }

  // Note CRUD operations
  Future<int> insertNote(Note note) async {
    Database db = await database;
    return await db.insert(noteTable, note.toMap());
  }

  Future<List<Note>> getNotes() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(noteTable);
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  Future<int> updateNote(Note note) async {
    Database db = await database;
    return await db.update(
      noteTable,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(int id) async {
    Database db = await database;
    return await db.delete(noteTable, where: 'id = ?', whereArgs: [id]);
  }
}
