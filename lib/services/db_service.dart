import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:todo_app/models/to_do_model.dart';

class DBService {
  static final DBService _instance = DBService._internal();

  factory DBService() => _instance;
  DBService._internal();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'to_dos.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(
      'CREATE TABLE to_dos (id TEXT PRIMARY KEY, title TEXT NOT NULL, description TEXT NOT NULL,  to_be_done INTEGER NOT NULL DEFAULT 1)',
    );
  }

  Future<void> insertToDo(ToDoModel todo) async {
    final db = await database;
    await db.insert('to_dos', todo.toMap());
  }

  Future<List<ToDoModel>> getAllToDos() async {
    final db = await database;
    final result = await db.query('to_dos');
    return result.map((map) => ToDoModel.fromMap(map)).toList();
  }

  Future<void> deleteToDo(String id) async {
    final db = await database;
    await db.delete('to_dos', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> updateToDo(ToDoModel todo) async {
    final db = await database;
    await db.update(
      'to_dos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }
}
