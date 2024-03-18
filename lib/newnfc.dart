import 'package:flutter/material.dart';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';
import 'package:nfc/dailysummary.dart';
import 'package:nfc/foodcourt.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


//String tapRecord = 'Food Distribution Date: $distributionDate\n'
   // 'Card UID: $cardUid\n'
   // 'Date-time for Tap: $currentDate\n'
  //  'Meal Type: $distributionType\n\n';

class User {
  int id;
  String uid;
  String datetime;
  String mealtype;

  User({required this.id, required this.uid, required this.datetime,required this.mealtype});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'uid': uid,
      'datetime': datetime,
      'meltype': mealtype
    };
  }
}
class DatabaseHelper {
  Database? _database;

  Future<Database?> get database async {
    if (_database != null) return _database;

    _database = await initializeDatabase();
    return _database;
  }

  Future<Database> initializeDatabase() async {
    String path = join(await getDatabasesPath(), 'user_database.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, email TEXT)",
        );
      },
    );
  }

  Future<void> insertUser(User user) async {
    final db = await database;
    await db?.insert('users', user.toMap());
  }

  Future<List<User>> getUsers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db!.query('users');
    return List.generate(maps.length, (i) {
      return User(
        id: maps[i]['id'],
        uid: maps[i]['uid'],
        datetime: maps[i]['datetime'],
        mealtype: maps[i]['mealtype']
      );
    });
  }

  Future<void> deleteUser(int userId) async {
    final db = await database;
    await db?.delete('users', where: 'id = ?', whereArgs: [userId]);
  }


  Future<void> deleteAllUsers() async {
    final db = await database;
    await db?.delete('users');
  }



}


class FoodDistributionScreen extends StatefulWidget {
  @override
  _FoodDistributionScreenState createState() => _FoodDistributionScreenState();
}

class _FoodDistributionScreenState extends State<FoodDistributionScreen> {
  String distributionType = '';
  String tapResult = '';
  Set<String> tappedCards = {};
  int totalDistributionCount = 0;
  String? currentDate;
  String? distributionDate;

  String? idcard;

  final dbHelper = DatabaseHelper();

  void recordTap(String cardUid) {
    // Check if the card has already been tapped for the specific meal
    if (tappedCards.contains(cardUid)) {
      showDialog(
        context: this.context,
        builder: (context) => AlertDialog(
          title: Text('Warning'),
          content: Text('Card has already been tapped for $distributionType.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // Record the tap
     currentDate = DateTime.now().toString();
     distributionDate = DateTime.now().toLocal().toString();
     String tapRecord = 'Food Distribution Date: $distributionDate\n'
        'Card UID: $cardUid\n'
        'Date-time for Tap: $currentDate\n'
        'Meal Type: $distributionType\n\n';

    // Update the UI
    setState(() {
      tapResult += tapRecord;
      tappedCards.add(cardUid);
      totalDistributionCount++;
      idcard = cardUid;
    });
  }



  void saveData() async {

        int iid = totalDistributionCount;
        String uii = idcard.toString();
        String datetimee = currentDate.toString();
        String mealtypee = distributionType;

    if (uii.isNotEmpty) {
      User newUser = User(
          id: iid,
          uid: uii,
          datetime: datetimee,
          mealtype: mealtypee
      );
      await dbHelper.insertUser(newUser);
      setState(() {
       // _tag!.id == "";
        //   dttt = "";
           iid == "";
           uii == "";
           datetimee = "";
           mealtypee = "";
      });}
  }

  Color _containeroneColor = Colors.black;
  Color _containertwoColor = Colors.black;

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Food Distribution'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Meal Type:',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: _containeroneColor,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                  textStyle: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
              onPressed: () {
                setState(() {
                  distributionType = 'Lunch';
                });


                _containeroneColor = Colors.blue;
                _containertwoColor = Colors.black;


              },
              child: Text('Lunch'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: _containertwoColor,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                  textStyle: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
              onPressed: () {
                setState(() {
                  distributionType = 'Dinner';
                });
                _containeroneColor = Colors.black;
                _containertwoColor = Colors.blue;
              },
              child: Text('Dinner'),
            ),
            SizedBox(height: 20),




            ElevatedButton(
              onPressed: () async {
                if (distributionType.isNotEmpty) {
                  // String cardUid = await FlutterNfcKit.poll();
                  NFCTag tag =  await FlutterNfcKit.poll();
                 // recordTap(cardUid);
                  recordTap(tag.id);
                } else {
                  // Show a message to select a meal type
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Error'),
                      content: Text('Please select a meal type.'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Text('Tap Card'),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(tapResult),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  textStyle: TextStyle(
                      fontSize: 15,
           
                      fontWeight: FontWeight.bold)),
               onPressed: () {
                saveData();

                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FoodDash()));

                // Add any other logic needed before closing
              },
              child: Text('Save Data'),
            ),
          ],
        ),
      ),
    );
  }
}