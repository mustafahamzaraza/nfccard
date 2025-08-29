import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _database;

  // Create the database
  static Future<Database?> get database async {
    if (_database != null) return _database;

    _database = await initDB();
    return _database;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'meal_database.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE meals(id INTEGER PRIMARY KEY, mealType TEXT, count TEXT, date TEXT, time TEXT)",
        );
      },
    );
  }

  // Insert a meal into the database
  static Future<void> insertMeal(Meal meal) async {
    final db = await database;
    await db?.insert(
      'meals',
      meal.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all meals from the database
  static Future<List<Meal>> meals() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('meals');

    return List.generate(maps.length, (i) {
      return Meal(
        mealType: maps[i]['mealType'],
        count: maps[i]['count'],
        date: maps[i]['date'],
        time: maps[i]['time'],
      );
    });
  }


  static Future<List<Meal>> getMealsByDate(String date) async{
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('meals',where: 'date = ?',whereArgs: [date],);
    return List.generate(maps.length, (i){
      return Meal(
        mealType: maps[i]['mealType'],
        count: maps[i]['count'],
        date: maps[i]['date'],
        time: maps[i]['time'],
      );
    });
  }




  static Future<List<Meal>> getMealsCountByDate(String date) async{
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('meals',where: 'date = ?',whereArgs: [date],);
    return List.generate(maps.length, (i){
      return Meal(
        mealType: maps[i]['mealType'],
        count: maps[i]['count'],
        date: maps[i]['date'],
        time: maps[i]['time'],
      );
    });
  }






}




class Meal {
  final String mealType;
  final String count;
  final String date;
  final String time;

  Meal({required this.mealType,required this.count, required this.date,required this.time});

  Map<String, dynamic> toMap() {
    return {
      'mealType': mealType,
      'count': count,
      'date': date,
      'time':time
    };
  }
}

