import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  // Singleton
  AppDatabase._init();
  static final AppDatabase instance = AppDatabase._init();

  static Database? _database;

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
      version: 2,
      onCreate: _createDB,
      onUpgrade: _onUpgrade, // <-- tambahkan onUpgrade
    );
  }

  Future _createDB(Database db, int version) async {
    // PRODUCTS
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        type TEXT,
        base_price REAL NOT NULL,
        stock INTEGER NOT NULL,
        category TEXT
      )
    ''');

    // MATERIALS
    await db.execute('''
      CREATE TABLE materials (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        unit_price REAL NOT NULL,
        FOREIGN KEY(product_id) REFERENCES products(id)
      )
    ''');

    // SALES
    await db.execute('''
      CREATE TABLE sales (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        price REAL NOT NULL,
        date TEXT NOT NULL,
        note TEXT,
        FOREIGN KEY(product_id) REFERENCES products(id)
      )
    ''');

    // PROFIT LOGS
    await db.execute('''
      CREATE TABLE profit_logs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL,
        profit REAL NOT NULL,
        date TEXT NOT NULL,
        FOREIGN KEY(product_id) REFERENCES products(id)
      )
    ''');

    // SNACK DATA
    await db.execute('''
      CREATE TABLE snack_data (
        product_id INTEGER PRIMARY KEY,
        expiration_date TEXT,
        FOREIGN KEY(product_id) REFERENCES products(id)
      )
    ''');
  }

  // migration handler
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2 && newVersion >= 2) {
      // tambahkan kolom `type` jika belum ada
      // sqlite tidak mendukung IF NOT EXISTS pada ADD COLUMN, jadi bungkus di try/catch
      try {
        await db.execute('ALTER TABLE products ADD COLUMN type TEXT;');
      } catch (e) {
        // kalau gagal (mis. kolom sudah ada), abaikan
        // print untuk debugging
        // ignore: avoid_print
        print('Migration: column `type` mungkin sudah ada: $e');
      }
    }

    // di masa depan dapat ditambahkan else if (oldVersion < 3) { ... }
  }

  Future<void> init() async {
    await database;
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
