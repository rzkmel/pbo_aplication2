// Placeholder for sales_dao.dart

import '../database/app_database.dart';

class SalesDao {
  final dbProvider = AppDatabase.instance;

  Future<int> insert(Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return await db.insert('sales', data);
  }

  Future<List<Map<String, dynamic>>> getBetween(String from, String to) async {
    final db = await dbProvider.database;
    return await db.rawQuery('SELECT * FROM sales WHERE date BETWEEN ? AND ?', [
      from,
      to,
    ]);
  }
}
