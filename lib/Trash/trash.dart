// import 'dart:async';
// import 'dart:io' show Platform, sleep;
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';
// import 'package:logging/logging.dart';
// import 'package:ndef/ndef.dart' as ndef;
// import 'package:nfc_manager/nfc_manager.dart';
// import 'package:flutter/material.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
//
// class User {
//   int id;
//   String name;
//   String email;
//   //String datetime;
//
//   User({required this.id, required this.name, required this.email,/*required this.datetime*/});
//
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'email': email,
//       //'datetime': datetime
//     };
//   }
// }
// class DatabaseHelper {
//    Database? _database;
//
//   Future<Database?> get database async {
//     if (_database != null) return _database;
//
//     _database = await initializeDatabase();
//     return _database;
//   }
//
//   Future<Database> initializeDatabase() async {
//     String path = join(await getDatabasesPath(), 'user_database.db');
//
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: (db, version) {
//         return db.execute(
//           "CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, email TEXT)",
//         );
//       },
//     );
//   }
//
//   Future<void> insertUser(User user) async {
//     final db = await database;
//     await db?.insert('users', user.toMap());
//   }
//
//   Future<List<User>> getUsers() async {
//     final db = await database;
//     final List<Map<String, dynamic>> maps = await db!.query('users');
//     return List.generate(maps.length, (i) {
//       return User(
//         id: maps[i]['id'],
//         name: maps[i]['name'],
//         email: maps[i]['email'],
//       //  datetime: maps[i]['datetime']
//       );
//     });
//   }
//
//    Future<void> deleteUser(int userId) async {
//      final db = await database;
//      await db?.delete('users', where: 'id = ?', whereArgs: [userId]);
//      }
//
//
//    Future<void> deleteAllUsers() async {
//      final db = await database;
//      await db?.delete('users');
//    }
//
//
//
// }
//
//
//
//
//
// class SensorsScreen extends StatefulWidget {
//   @override
//   _MyAppState createState() => _MyAppState();
// }
//
// class _MyAppState extends State<SensorsScreen> with SingleTickerProviderStateMixin {
//   String _platformVersion = '';
//   NFCAvailability _availability = NFCAvailability.not_supported;
//   NFCTag? _tag;
//   String? _result, _writeResult;
//   late TabController _tabController;
//   List<ndef.NDEFRecord>? _records;
//
//   String? dttt;
//
//   int tapCount = 0;
//  // int tapCounttwo = 0;
//   bool jetk = false;
//
//
//
//
// // final list = ['a','b'];
// // final duplicates = list.duplicates;
//
//
//     List<String> country = [];
//
//     List DupCountry = [];
//
//
//
//     String iddisplay = '';
//     String countdisplay = '';
//
//
//
//
//    Set<String> scannedCardIds = {};
//
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//
//
//
//     if (!kIsWeb)
//       _platformVersion = '${Platform.operatingSystem} ${Platform.operatingSystemVersion}';
//     else
//       _platformVersion = 'Web';
//     initPlatformState();
//     _tabController = new TabController(length: 2, vsync: this);
//     _records = [];
//
//     //if(jetk = true)
//    // {
//      nFC();
//    // }
//
//
//   }
//
//   // Platform messages are asynchronous, so we initialize in an async method.
//   Future<void> initPlatformState() async {
//     NFCAvailability availability;
//     try {
//       availability = await FlutterNfcKit.nfcAvailability;
//     } on PlatformException {
//       availability = NFCAvailability.not_supported;
//     }
//
//     // If the widget was removed from the tree while the asynchronous platform
//     // message was in flight, we want to discard the reply rather than calling
//     // setState to update our non-existent appearance.
//     if (!mounted) return;
//
//     setState(() {
//       // _platformVersion = platformVersion;
//       _availability = availability;
//     });
//   }
//
//
//   void nFC() {
//     try {
//
//
//       Timer.periodic(const Duration(seconds: 2), (timer) async{
//
//         NFCTag tag = await FlutterNfcKit.poll();
//
//        // if(!scannedCardIds.contains(_tag!.id)){
//           setState(() {
//          if(!scannedCardIds.contains(_tag!.id)) {
//            _tag = tag;
//            scannedCardIds.add(_tag!.id);
//            tapCount++;
//            countdisplay = tapCount.toString();
//            iddisplay = _tag!.id;
//          }
//          else{
//            showToast();
//            _tag == "";
//          }
//           });
//        // }
//         //else{
//           //showToast();
//           //_tag == "";
//            //  await FlutterNfcKit.finish();
//
//
//         //}
//
//
//
//
//         // setState(() {
//         //
//         //       _tag = tag;
//         //       country.add(_tag!.id);
//         //       tapCount++;
//         //       countdisplay = tapCount.toString();
//         //       iddisplay = _tag!.id;
//         //       // String cardNumber = _tag!.id;
//          //       // DateTime dateTime = DateTime.now();
//         //       // dttt = dateTime.toString();
//         //
//         // });
//
//
//
//        // await FlutterNfcKit.setIosAlertMessage("Working on it...");
//         //new
//         // Future.delayed(const Duration(seconds: 3), () {
//         //   NfcManager.instance.startSession(onDiscovered: (NfcTag tag) async {
//         //     setState(() {
//         //      // tapCount++;
//         //     //  print('tappp: $tapCount');
//         //     });
//         //   });
//         // });
//
//
//         //Future.delayed(const Duration(seconds: 2), () {
//           //setState(() async{
//            // _tag == "";
//           //  await FlutterNfcKit.finish();
//          // });
//         //});
//         //Future.delayed(const Duration(seconds: 3), () async{
//          // NFCTag tag = await FlutterNfcKit.poll();
//          // setState(() {
//          //   _tag = tag;
//         //  });
//         //});
//
//
//         if (tag.standard == "ISO 14443-4 (Type B)") {
//           String result1 =
//           await FlutterNfcKit.transceive("00B0950000");
//           String result2 = await FlutterNfcKit.transceive(
//               "00A4040009A00000000386980701");
//           setState(() {
//             _result = '1: $result1\n2: $result2\n';
//           });
//         }
//         else if (tag.type == NFCTagType.iso18092) {
//           String result1 =
//           await FlutterNfcKit.transceive("060080080100");
//           setState(() {
//             _result = '1: $result1\n';
//           });
//         }
//         else if (tag.type == NFCTagType.mifare_ultralight || tag.type == NFCTagType.mifare_classic ||
//             tag.type == NFCTagType.iso15693) {
//           var ndefRecords = await FlutterNfcKit.readNDEFRecords();
//           var ndefString = '';
//           for (int i = 0; i < ndefRecords.length; i++) {
//                 ndefString += '${i + 1}: ${ndefRecords[i]}\n';
//           }
//           setState(() {
//             _result = ndefString;
//           });
//         }
//         else if (tag.type == NFCTagType.webusb) {
//           var r = await FlutterNfcKit.transceive(
//               "00A4040006D27600012401");
//           print(r);
//         }
//
//
//       });
//
//
//     }
//     catch (e) {
//       setState(() {
//         _result = 'error: $e';
//       });
//     }
//
//     // Pretend that we are working
//     //if (!kIsWeb) sleep(new Duration(seconds: 1));
//     //await FlutterNfcKit.finish(iosAlertMessage: "Finished!");
//     //nfc stopped using above method
//   }
//
//
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final dbHelper = DatabaseHelper();
//
//
//   int idn = 0;
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       //MaterialApp(
//       //home:
//       Scaffold(
//         appBar: AppBar(
//           title: const Text('NFC Kit '),
//         ),
//         body: Scrollbar(
//             child: SingleChildScrollView(
//                 child: Center(
//                     child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: <Widget>[
//                           const SizedBox(height: 20),
//                           Text('Count: ${tapCount.toString()}'),
//                           const SizedBox(height: 10),
//                           Padding(
//                                padding: const EdgeInsets.symmetric(horizontal: 20),
//                                child: _tag != null
//                                   ? Text(
//                                   'ID: ${_tag!.id}\nStandard: ${_tag!.standard}\n'
//                                       'Type: ${_tag!.type}\n'
//                                       //'ATQA: ${_tag!.atqa}\n'
//                                      // 'SAK: ${_tag!.sak}\n'
//                                   //    'Historical Bytes: ${_tag!.historicalBytes}\n'
//                                     //  'Protocol Info: ${_tag!.protocolInfo}\n'
//                                 //      'Application Data: ${_tag!.applicationData}\n'
//                               //        'Higher Layer Response: ${_tag!.hiLayerResponse}\nManufacturer: ${_tag!.manufacturer}\nSystem Code: ${_tag!.systemCode}\nDSF ID: ${_tag!.dsfId}\nNDEF Available: ${_tag!.ndefAvailable}\nNDEF Type: ${_tag!.ndefType}\nNDEF Writable: ${_tag!.ndefWritable}\nNDEF Can Make Read Only: ${_tag!.ndefCanMakeReadOnly}\nNDEF Capacity: ${_tag!.ndefCapacity}\n\n Transceive Result:\n$_result'
//                               )
//                                   : const Text('No tag polled yet.')),
//
//
//                           SizedBox(height: 70,),
//
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               ElevatedButton(onPressed: (){
//                                  _insertUser();
//                                  idn++;
//                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                                      content: Text('Card Number: ${iddisplay} ,Count: ${countdisplay}')));
//
//                               }, child: Text('Save Data')),
//                               ElevatedButton(onPressed: () async{
//                                 // await dbHelper.deleteUser(idn); single user
//                                 await dbHelper.deleteAllUsers();
//                               }, child: Text('Delete Data')),
//                             ],
//                           ),
//
//
//                           //Expanded(
//                             //child:
//                             SizedBox(
//                               height: MediaQuery.of(context).size.height/1.5,
//                               child: FutureBuilder<List<User>>(
//                                 future: dbHelper.getUsers(),
//                                 builder: (context, snapshot) {
//                                   if (snapshot.connectionState == ConnectionState.waiting) {
//                                     return CircularProgressIndicator();
//                                   } else if (snapshot.hasError) {
//                                     return Text('Error: ${snapshot.error}');
//                                   } else {
//                                     return Container(
//                                       //color: Colors.black,
//                                       height: MediaQuery.of(context).size.height/1.5,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount: snapshot.data!.length,
//                                         itemBuilder: (context, index) {
//                                           return ListTile(
//                                             title: Text('Count ${snapshot.data![index].name}',style: TextStyle(color: Colors.black),),
//                                             subtitle: Text('Serial number ${snapshot.data![index].email}',style: TextStyle(color: Colors.black),),
//                                           );
//                                         },
//                                       ),
//                                     );
//                                   }
//
//                                 },
//                               ),
//                             ),
//                           //),
//
//                          ]
//
//                     )
//                 )
//             )
//         ),
//         );
//     //);
//   }
//
//
//
//   void showToast() {
//
//     Fluttertoast.showToast(
//         msg: 'Can not use card twice',
//         toastLength: Toast.LENGTH_SHORT
//     );
//
//   }
// }