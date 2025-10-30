import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../modelos/note.dart';

class NoteDb {
  NoteDb._();

  static final NoteDb instance = NoteDb._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'demo_crud.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await db.execute(
          ''' CREATE TABLE notes(id INTEGER PRYMARY KEY AUTOINCREMENT,
    text TEXT NOT NULL, 
    fecha TEXT,
    categoria TEXT

    ); ''',
        );
      },
    );
    return _db!;
  }

  //create
  Future<int> create(Note n) async {
    final db = await database;
    return db.insert('notes', n.toMap()..remove('id'));
  }

  //update
  Future<int> update(Note n) async {
    final db = await database;
    return db.update(
      'notes',
      {'text': n.text},
      where: 'id = ?',
      whereArgs: [n.id],
    );
  }

  //delete

  Future<int> delete(int id) async {
    final db = await database;
    return db.delete('notes', where: 'id  = ?', whereArgs: [id]);
  }

  //read list
  Future<List<Note>> readAll() async {
    final db = await database;
    final res = await db.query('notes', orderBy: 'id DESC');
    return res.map((e) => Note.fromMap(e)).toList();
  }
}
