// Placeholder for snack_dao.dart

// DAO untuk snack_data (expiration)
import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';

class SnackDao {
  final dbProvider = AppDatabase.instance;

  Future<int> insertOrUpdate(int productId, String? expirationDate) async {
    final db = await dbProvider.database;
    // upsert sederhana: cek dulu
    final existing = await db.query(
      'snack_data',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    if (existing.isEmpty) {
      return await db.insert('snack_data', {
        'product_id': productId,
        'expiration_date': expirationDate,
      });
    } else {
      return await db.update(
        'snack_data',
        {'expiration_date': expirationDate},
        where: 'product_id = ?',
        whereArgs: [productId],
      );
    }
  }

  Future<Map<String, dynamic>?> getByProductId(int productId) async {
    final db = await dbProvider.database;
    final res = await db.query(
      'snack_data',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    if (res.isNotEmpty) return res.first;
    return null;
  }
}
