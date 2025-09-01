import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/contact.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<
    Database
  >
  get database async {
    if (_database !=
        null)
      return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<
    Database
  >
  _initDB() async {
    String path = join(
      await getDatabasesPath(),
      'contacts.db',
    );
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(
    Database db,
    int version,
  ) async {
    await db.execute(
      '''
      CREATE TABLE contacts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        phone TEXT,
        imagePath TEXT
      )
    ''',
    );
  }

  Future<
    int
  >
  insertContact(
    Contact contact,
  ) async {
    final db = await database;
    return await db.insert(
      'contacts',
      contact.toMap(),
    );
  }

  Future<
    List<
      Contact
    >
  >
  getContacts() async {
    final db = await database;
    final result = await db.query(
      'contacts',
    );
    return result
        .map(
          (
            map,
          ) => Contact.fromMap(
            map,
          ),
        )
        .toList();
  }

  Future<
    int
  >
  deleteContact(
    int id,
  ) async {
    final db = await database;
    return await db.delete(
      'contacts',
      where: 'id = ?',
      whereArgs: [
        id,
      ],
    );
  }

  Future<
    int
  >
  updateContact(
    Contact contact,
  ) async {
    final db = await database;
    return await db.update(
      'contacts',
      contact.toMap(),
      where: 'id = ?',
      whereArgs: [
        contact.id,
      ],
    );
  }

  Future<
    int
  >
  removeContact(
    int id,
  ) async {
    final Database db = await database;
    return await db.delete(
      'contacts',
      where: 'id = ?',
      whereArgs: [
        id,
      ],
    );
  }
}
