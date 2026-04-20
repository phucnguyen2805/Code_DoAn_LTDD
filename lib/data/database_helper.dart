import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('app_database.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
      onConfigure: _onConfigure,
    );
  }

  Future _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future _createDB(Database db, int version) async {
    // 1. Users Table (Needed for FK constraints)
    await db.execute('''
      CREATE TABLE Users (
        id TEXT PRIMARY KEY,
        username TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        role TEXT DEFAULT 'user',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // 2. Categories Table
    await db.execute('''
      CREATE TABLE Categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        parent_id TEXT,
        description TEXT,
        slug TEXT UNIQUE NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        is_active INTEGER DEFAULT 1,
        FOREIGN KEY (parent_id) REFERENCES Categories (id) ON DELETE CASCADE
      )
    ''');

    // 3. Books Table
    await db.execute('''
      CREATE TABLE Books (
        id TEXT PRIMARY KEY,
        seller_id TEXT NOT NULL,
        category_id TEXT NOT NULL,
        title TEXT NOT NULL,
        author TEXT NOT NULL,
        price REAL NOT NULL,
        condition TEXT,
        description TEXT,
        status TEXT DEFAULT 'draft',
        reject_reason TEXT,
        published_at TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (seller_id) REFERENCES Users (id) ON DELETE CASCADE,
        FOREIGN KEY (category_id) REFERENCES Categories (id) ON DELETE RESTRICT
      )
    ''');

    // 4. BookImages Table
    await db.execute('''
      CREATE TABLE BookImages (
        id TEXT PRIMARY KEY,
        book_id TEXT NOT NULL,
        image_url TEXT NOT NULL,
        sort_order INTEGER DEFAULT 0,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (book_id) REFERENCES Books (id) ON DELETE CASCADE
      )
    ''');

    // 5. Favorites Table
    await db.execute('''
      CREATE TABLE Favorites (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        book_id TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES Users (id) ON DELETE CASCADE,
        FOREIGN KEY (book_id) REFERENCES Books (id) ON DELETE CASCADE,
        UNIQUE(user_id, book_id)
      )
    ''');

    // 6. BookReports Table
    await db.execute('''
      CREATE TABLE BookReports (
        id TEXT PRIMARY KEY,
        reporter_id TEXT NOT NULL,
        book_id TEXT NOT NULL,
        reason TEXT NOT NULL,
        description TEXT,
        status TEXT DEFAULT 'open',
        admin_note TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (reporter_id) REFERENCES Users (id) ON DELETE CASCADE,
        FOREIGN KEY (book_id) REFERENCES Books (id) ON DELETE CASCADE,
        UNIQUE(reporter_id, book_id)
      )
    ''');

    // Create Indexes
    await db.execute(
      'CREATE INDEX idx_categories_parent ON Categories(parent_id)',
    );
    await db.execute(
      'CREATE UNIQUE INDEX uq_categories_parent_name ON Categories(parent_id, name)',
    );
    await db.execute('CREATE INDEX idx_books_category ON Books(category_id)');
    await db.execute('CREATE INDEX idx_books_seller ON Books(seller_id)');
    await db.execute('CREATE INDEX idx_books_status ON Books(status)');
    await db.execute('CREATE INDEX idx_books_price ON Books(price)');
    await db.execute('CREATE INDEX idx_bookimages_book ON BookImages(book_id)');
    await db.execute('CREATE INDEX idx_reports_status ON BookReports(status)');
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
