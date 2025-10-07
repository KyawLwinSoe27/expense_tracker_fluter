import 'package:expense_tracker/data/services/local/database_helper.dart';


class UserDataDao {
  final DatabaseHelper dbProvider;
  final String tableName = 'expenses';

  UserDataDao(this.dbProvider); // inject DatabaseHelper

  Future<int> insertExpense(Map<String, dynamic> expense) async {
    final db = await dbProvider.database;
    return await db.insert(tableName, expense);
  }

  Future<List<Map<String, dynamic>>> getAllExpenses() async {
    final db = await dbProvider.database;
    return await db.query(
      tableName
    );
  }

  Future<int> updateExpense(Map<String, dynamic> expense) async {
    final db = await dbProvider.database;
    return await db.update(
      tableName,
      expense,
      where: 'id = ?',
      whereArgs: [expense['id']],
    );
  }

  Future<int> deleteExpense(int id) async {
    final db = await dbProvider.database;
    return await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Map<String, dynamic>>> getUnsyncedExpenses() async {
    final db = await dbProvider.database;
    return await db.query(
      tableName,
      where: 'isSynced = ?',
      whereArgs: [0],
    );
  }
}
