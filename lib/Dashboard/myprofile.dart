// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nfc/Trash/trash.dart';
// import 'package:nfc/mod.dart';
// import 'package:nfc/signin.dart';
// import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';

 // import 'package:nfc/saveddata.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'package:nfc_manager/nfc_manager.dart';
//
// class MyProfile extends StatefulWidget {
//   const MyProfile({super.key});
//
//   @override
//   State<MyProfile> createState() => _MyProfileState();
// }
//
// class _MyProfileState extends State<MyProfile> {
//
//
//     int tapCount = 0;
//   List<TapData> tapLogs = [];
//
//   ValueNotifier<dynamic> result = ValueNotifier(null);
//
//   String _cardId = '';
//
//   String _uuid = '';
//
//   @override
//   void initState() {
//     super.initState();
//     initNFC();
//     initDatabase();
//   }
//
//
//
//
//   // Initialize NFC
//   void initNFC() async {
//
//
//    // _readNfc();
//
//
//     NfcManager.instance.startSession(onDiscovered: (NfcTag tag) async {
//       setState(() {
//         tapCount++;
//         print('tappp: $tapCount');
//         String cardNumber = _cardId/*tag.id*/;
//         DateTime dateTime = DateTime.now();
//         // _uuid = tag.data.toString();
//
//
//         Uint8List identifier= Uint8List.fromList(tag.data["mifareultralight"]['identifier']);
//         _uuid = identifier.map((e) => e.toRadixString(16).padLeft(2, '0')).join(':');
//
//
//         //result.value = tag.data;
//         //_tagdata = tag.data.toString();
//         // _tagdata = tag.data.toString();
//         saveTapData(TapData(cardNumber: cardNumber, dateTime: dateTime, id: 0));
//       });
//
//
//      // NdefMessage message = await tag.
//
//       // NfcManager.instance.stopSession();
//     });
//
//
//
//
//
//
//
//     // setState(() {
//     //       tapCount++;
//     //       print('tappp: $tapCount');
//     //       String cardNumber = tag.id;
//     //       DateTime dateTime = DateTime.now();
//     //       saveTapData(TapData(cardNumber: cardNumber, dateTime: dateTime, id: 0));
//     // });
//     // await FlutterNfcKit.registerReadCallback((NFCTag tag) {
//     //   setState(() {
//     //     tapCount++;
//     //     String cardNumber = tag.id;
//     //     DateTime dateTime = DateTime.now();
//     //     saveTapData(TapData(cardNumber: cardNumber, dateTime: dateTime, id: 0));
//     //   });
//     // });
//   }
//
//
//   // Future<void> _readNfc() async{
//   //   try{
//   //      String uuid = await FlutterNfcKit.poll().toString();
//   //      setState(() {
//   //        _uuid = uuid;
//   //      });
//   //   }catch (e){
//   //     print('catched $e');
//   //   }
//   // }
//
//   // Initialize database
//   void initDatabase() async {
//
//
//     final Future<Database> database = openDatabase(
//       join(await getDatabasesPath(), 'tap_database.db'),
//       onCreate: (db, version) {
//         return db.execute(
//           "CREATE TABLE taps(id INTEGER PRIMARY KEY, cardNumber TEXT, dateTime TEXT)",
//         );
//       },
//       version: 1,
//     );
//
//     // Retrieve data
//     final db = await database;
//     final List<Map<String, dynamic>> maps = await db.query('taps');
//     setState(() {
//       tapLogs = List.generate(maps.length, (i) {
//         return TapData.fromMap(maps[i]);
//       });
//     });
//   }
//
//   // Save data
//   Future<void> saveTapData(TapData tapData) async {
//     final Future<Database> database = openDatabase(
//       join(await getDatabasesPath(), 'tap_database.db'),
//     );
//     final Database db = await database;
//     await db.insert('taps', tapData.toMap(),
//         conflictAlgorithm: ConflictAlgorithm.replace);
//   }
//
//
//
//   Future<List<TapData>> getTapData() async {
//     final Future<Database> database = openDatabase(
//       join(await getDatabasesPath(), 'tap_database.db'),
//     );
//     final Database db = await database;
//     final List<Map<String, dynamic>> maps = await db.query('taps');
//     return List.generate(maps.length, (i) {
//       return TapData(
//         id: maps[i]['id'],
//         cardNumber: maps[i]['cardNumber'],
//         dateTime: maps[i]['dateTime'],
//       );
//     });
//   }
//
//
//     @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('NFC'),
//       ),
//       body: Column(
//         //crossAxisAlignment: CrossAxisAlignment.center,
//         children: <Widget>[
//           SizedBox(height: 20),
//           Text(
//             'Tap Count: $tapCount',
//             style: TextStyle(fontSize: 20),
//           ),
//           SizedBox(height: 30,),
//           Padding(
//             padding: EdgeInsets.only(left: 10,right: 10),
//             child: Align(
//               alignment: Alignment.topLeft,
//               child: Text(
//                    'Serial Number: $_uuid',
//                 style: TextStyle(fontSize: 13),
//                 maxLines: 5,
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           Expanded(
//              child: ListView.builder(
//               itemCount: tapLogs.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                       'Card Number: ${tapLogs[index].cardNumber}\nDate: ${tapLogs[index].dateTime.toString()}'),
//                 );
//               },
//             ),
//           ),
//           ElevatedButton(onPressed: (){
//             // NfcManager.instance.stopSession();
//             Navigator.of(context).push(MaterialPageRoute(builder: (context) => F()));
//           }, child: Text("View Saved Data")),
//         ],
//       ),
//     );
//   }
// }
//
//
//
//
//
//
//
