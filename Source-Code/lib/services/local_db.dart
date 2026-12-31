import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class LocalDb {
  LocalDb._();

  static final LocalDb instance = LocalDb._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'responda.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE profile (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE bookmarks (
            title TEXT PRIMARY KEY
          )
        ''');
        await db.execute('''
          CREATE TABLE completed_topics (
            title TEXT PRIMARY KEY
          )
        ''');
        await db.execute('''
          CREATE TABLE quiz_results (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            score INTEGER NOT NULL,
            total INTEGER NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  Future<Map<String, String>> loadProfile() async {
    final db = await database;
    final rows = await db.query('profile');
    return {for (final r in rows) r['key'] as String: r['value'] as String};
  }

  Future<void> setProfileValue(String key, String value) async {
    final db = await database;
    await db.insert(
      'profile',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<String>> loadBookmarks() async {
    final db = await database;
    final rows = await db.query('bookmarks');
    return rows.map((r) => r['title'] as String).toList();
  }

  Future<void> addBookmark(String title) async {
    final db = await database;
    await db.insert(
      'bookmarks',
      {'title': title},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> removeBookmark(String title) async {
    final db = await database;
    await db.delete('bookmarks', where: 'title = ?', whereArgs: [title]);
  }

  Future<List<String>> loadCompletedTopics() async {
    final db = await database;
    final rows = await db.query('completed_topics');
    return rows.map((r) => r['title'] as String).toList();
  }

  Future<void> addCompletedTopic(String title) async {
    final db = await database;
    await db.insert(
      'completed_topics',
      {'title': title},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> removeCompletedTopic(String title) async {
    final db = await database;
    await db.delete('completed_topics', where: 'title = ?', whereArgs: [title]);
  }

  Future<void> insertQuizResult(int score, int total) async {
    final db = await database;
    await db.insert('quiz_results', {
      'score': score,
      'total': total,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<Map<String, int>?> loadLatestQuizResult() async {
    final db = await database;
    final rows = await db.query(
      'quiz_results',
      orderBy: 'id DESC',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return {
      'score': rows.first['score'] as int,
      'total': rows.first['total'] as int,
    };
  }
}
