import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/card_item.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _openDatabase();
    return _database!;
  }

  Future<Database> _openDatabase() async {
  return openDatabase(
    'cards.db',
    version: 2,
    onCreate: _createTable,
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 2) {
        await db.execute('ALTER TABLE cards ADD COLUMN element TEXT;');
        await db.execute('ALTER TABLE cards ADD COLUMN ability TEXT;');
        await db.execute('ALTER TABLE cards ADD COLUMN imagePath TEXT;');
      }
    },
  );
}


  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cards(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        type TEXT,
        power INTEGER,
        defense INTEGER,
        rarity TEXT,
        level INTEGER,
        element TEXT,
        ability TEXT,
        imagePath TEXT
      )
    ''');
  }

  Future<int> insertCard(CardItem card) async {
    final db = await database;
    return await db.insert('cards', card.toMap());
  }

  Future<List<CardItem>> getCards() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cards');
    return List.generate(maps.length, (i) => CardItem.fromMap(maps[i]));
  }

  Future<int> updateCard(CardItem card) async {
    final db = await database;
    return await db.update('cards', card.toMap(),
        where: 'id = ?', whereArgs: [card.id]);
  }

  Future<int> deleteCard(int id) async {
    final db = await database;
    return await db.delete('cards', where: 'id = ?', whereArgs: [id]);
  }
}
