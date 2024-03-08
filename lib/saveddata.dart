import 'package:flutter/material.dart';
import 'package:nfc/main.dart';
import 'package:flutter/material.dart';
import 'package:nfc/mod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class SavedData extends StatefulWidget {
  const SavedData({super.key});

  @override
  State<SavedData> createState() => _SavedDataState();
}

class _SavedDataState extends State<SavedData> {

  late Future<List<TapData>> tapDataFuture;

  Future<List<TapData>> getTapData() async {
    final Future<Database> database = openDatabase(
      join(await getDatabasesPath(), 'tap_database.db'),
    );
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('taps');
    return List.generate(maps.length, (i) {
      return TapData(
        id: maps[i]['id'],
        cardNumber: maps[i]['cardNumber'],
        dateTime: maps[i]['dateTime'],
      );
    });
  }


  @override
  void initState() {
    super.initState();
    tapDataFuture = getTapData();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Saved Data')),
      ),
      body: FutureBuilder<List<TapData>>(
        future: tapDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final tapData = snapshot.data!;
            return ListView.builder(
              itemCount: tapData.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("ID : ${tapData[index].id.toString()} Date : ${tapData[index].dateTime.toString()}"
                  ),
                  // You can display other information here if needed
                );
              },
            );
          }
        },
      ),


      //   body: Column(
    //     children: [
    //
    //   Card(
    //   child: Column(
    //   mainAxisSize: MainAxisSize.min,
    //     children: <Widget>[
    //       const ListTile(
    //         title: Text(''),
    //         subtitle: Text(''),
    //       ),
    //     ],
    //   ),
    // )
    //
    //
    //
    // ],
    //   ),



    );
  }
}
