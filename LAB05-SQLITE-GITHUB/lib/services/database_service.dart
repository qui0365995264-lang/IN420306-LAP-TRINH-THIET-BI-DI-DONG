
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../models/user_model.dart';

class DatabaseService {
  // Singleton: chỉ tồn tại một đối tượng DatabaseService
  DatabaseService._privateConstructor();

  static final DatabaseService instance =
  DatabaseService._privateConstructor();

  Database? _database;

  final Uuid _uuid = const Uuid();

  // Khởi tạo / lấy lại database đã mở
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  // Khởi tạo SQLite Database
  Future<Database> initDatabase() async {
    final directory = await getApplicationDocumentsDirectory();

    final path = '${directory.path}/users.db';

    return await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Users (
            id TEXT PRIMARY KEY,
            name TEXT,
            email TEXT,
            age INTEGER
          )
        ''');
      },
    );
  }

  // CREATE: Thêm người dùng
  Future<int> insertUser(UserModel user) async {
    final db = await database;

    return await db.insert(
      'Users',
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ: Lấy toàn bộ danh sách người dùng
  Future<List<UserModel>> getUsers() async {
    final db = await database;

    final List<Map<String, dynamic>> maps =
    await db.query(
      'Users',
      orderBy: 'name ASC',
    );

    return maps.map((map) => UserModel.fromJson(map)).toList();
  }

  // UPDATE: Chỉnh sửa thông tin người dùng
  Future<int> editUser(UserModel user) async {
    final db = await database;

    return await db.update(
      'Users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  // DELETE: Xóa người dùng
  Future<int> deleteUser(String id) async {
    final db = await database;

    return await db.delete(
      'Users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Tạo ID duy nhất cho người dùng
  String generateId() {
    return _uuid.v4();
  }

  // Đóng kết nối database khi cần
  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
