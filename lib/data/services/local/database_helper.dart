import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static const int _databaseVersion = 1;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // Get the library directory for iOS, or the default databases directory for Android.
    Directory directory;
    if (Platform.isIOS) {
      directory = await getLibraryDirectory(); // Library directory is preferred for iOS.
    } else {
      directory = await getApplicationDocumentsDirectory(); // Default for Android or others.
    }

    String path = join(directory.path, 'pristine.db');
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {

  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {}
}
