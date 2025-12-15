// Placeholder for profit_dao.dart

import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';

class ProfitDao {
  final dbProvider = AppDatabase.instance;

  Future<int> insert(Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return await db.insert('profit_logs', data);
  }

  Future<List<Map<String, dynamic>>> getByProductId(int productId) async {
    final db = await dbProvider.database;
    return await db.query(
      'profit_logs',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  Future<List<Map<String, dynamic>>> getBetween(String from, String to) async {
    final db = await dbProvider.database;
    return await db.rawQuery(
      'SELECT * FROM profit_logs WHERE date BETWEEN ? AND ?',
      [from, to],
    );
  }
}
