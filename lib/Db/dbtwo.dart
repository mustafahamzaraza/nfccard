import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelperTwo {
  static Database? _databasenew;

  // Create the database
  static Future<Database?> get database async {
    if (_databasenew != null) return _databasenew;

    _databasenew = await initDB();
    return _databasenew;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'meal_databasenew.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE mealsnew(id INTEGER PRIMARY KEY, mealType TEXT, count TEXT, date TEXT, time TEXT)",
        );
      },
    );
  }

  // Insert a meal into the database
  static Future<void> insertMeal(MealNew mealnew) async {
    final db = await database;
    await db?.insert(
      'mealsnew',
      mealnew.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all meals from the database
  static Future<List<MealNew>> mealsnew() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('mealsnew');

    return List.generate(maps.length, (i) {
      return MealNew(
        mealType: maps[i]['mealType'],
        count: maps[i]['count'],
        date: maps[i]['date'],
        time: maps[i]['time'],
      );
    });
  }


  static Future<List<MealNew>> getMealsSummaryByDate(String date) async{
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('mealsnew',where: 'date = ?',whereArgs: [date],);
    return List.generate(maps.length, (i){
      return MealNew(
        mealType: maps[i]['mealType'],
        count: maps[i]['count'],
        date: maps[i]['date'],
        time: maps[i]['time'],
      );
    });
  }


  static Future<List<MealNew>> getMealsCountByDate(String date) async{
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('mealsnew',where: 'date = ?',whereArgs: [date],);
    return List.generate(maps.length, (i){
      return MealNew(
        mealType: maps[i]['mealType'],
        count: maps[i]['count'],
        date: maps[i]['date'],
        time: maps[i]['time'],
      );
    });
  }


}

class MealNew {
  final String mealType;
  final String count;
  final String date;
  final String time;

  MealNew({required this.mealType,required this.count, required this.date,required this.time});

  Map<String, dynamic> toMap() {
    return {
      'mealType': mealType,
      'count': count,
      'date': date,
      'time':time
    };
  }
}

