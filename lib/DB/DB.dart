import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DB{
  static Database? _db;
  static Future<Database> get database async {
    if (_db != null ) return _db!;
    _db = await openDatabase(
      join(await getDatabasesPath(), 'cart.db'),
      version:1,
      onCreate:(db,version){
        return db.execute('''
        CREATE TABLE cart(
        id INTEGER PRIMARY KEY AUTOINCREMET, 
        title TEXT,
        image TEXT,
        description TEXT,
        price REAL
        )
        ''');
      },
    );
    return _db!;
  }
}