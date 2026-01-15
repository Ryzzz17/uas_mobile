// lib/database/db_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/order_model.dart';

class DbHelper {
  static final DbHelper _instance = DbHelper._internal();
  static Database? _database;

  factory DbHelper() => _instance;
  DbHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'food_order.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE orders(id INTEGER PRIMARY KEY AUTOINCREMENT, foodName TEXT, quantity INTEGER, note TEXT)',
        );
      },
    );
  }

  // CREATE
  Future<int> insertOrder(OrderModel order) async {
    Database db = await database;
    return await db.insert('orders', order.toMap());
  }

  // READ
  Future<List<OrderModel>> getOrders() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('orders');
    return List.generate(maps.length, (i) => OrderModel.fromMap(maps[i]));
  }

  // UPDATE
  Future<int> updateOrder(OrderModel order) async {
    Database db = await database;
    return await db.update('orders', order.toMap(), where: 'id = ?', whereArgs: [order.id]);
  }

  // DELETE
  Future<int> deleteOrder(int id) async {
    Database db = await database;
    return await db.delete('orders', where: 'id = ?', whereArgs: [id]);
  }
}