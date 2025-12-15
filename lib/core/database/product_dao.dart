// Placeholder for product_dao.dart

import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';

class ProductDao {
  final dbProvider = AppDatabase.instance;

  Future<int> insert(Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return await db.insert('products', data);
  }

  Future<int> update(int id, Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return await db.update('products', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> delete(int id) async {
    final db = await dbProvider.database;
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getAll() async {
    final db = await dbProvider.database;
    return await db.query('products');
  }

  Future<Map<String, dynamic>?> getById(int id) async {
    final db = await dbProvider.database;
    final res = await db.query('products', where: 'id = ?', whereArgs: [id]);
    if (res.isNotEmpty) return res.first;
    return null;
  }
}
