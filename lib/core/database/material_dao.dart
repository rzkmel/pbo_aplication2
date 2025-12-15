// Placeholder for material_dao.dart

import '../database/app_database.dart';

class MaterialDao {
  final dbProvider = AppDatabase.instance;

  Future<int> insert(Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return await db.insert('materials', data);
  }

  Future<List<Map<String, dynamic>>> getByProductId(int productId) async {
    final db = await dbProvider.database;
    return await db.query(
      'materials',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }
}
