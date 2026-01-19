import 'package:frontend/models/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class AuthLocalRepository {
  String tableName = "Users";

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, 'auth.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          '''CREATE TABLE $tableName (
          id TEXT PRIMARY KEY NOT NULL, 
          name TEXT NOT NULL, 
          email TEXT NOT NULL, 
          token TEXT NOT NULL,
          createdAt int NOT NULL,
          updatedAt int NOT NULL)''',
        );
      },
    );
  }

  Future<void> insertUser(UserModel user) async {
    final db = await database;
    await db.insert(tableName, user.toJson(),conflictAlgorithm: ConflictAlgorithm.replace);
}
Future<UserModel?> getUser() async {
  final db = await database;
  final result = await db.query(tableName,limit: 1);
  if(result.isNotEmpty){
    return UserModel.fromJson(result.first);
  }
  return null;
}
}