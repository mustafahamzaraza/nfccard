// import 'package:flutter/material.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// class User {
//   int id;
//   String name;
//   String email;
//
//   User({required this.id, required this.name, required this.email});
//
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'email': email,
//     };
//   }
// }
//
// class DatabaseHelper {
//   late Database _database;
//
//   Future<Database> get database async {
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
//     await db.insert('users', user.toMap());
//   }
//
//   Future<List<User>> getUsers() async {
//     final db = await database;
//     final List<Map<String, dynamic>> maps = await db.query('users');
//     return List.generate(maps.length, (i) {
//       return User(
//         id: maps[i]['id'],
//         name: maps[i]['name'],
//         email: maps[i]['email'],
//       );
//     });
//   }
// }
//
// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final dbHelper = DatabaseHelper();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('SQLite Demo'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             TextField(
//               controller: _nameController,
//               decoration: InputDecoration(labelText: 'Name'),
//             ),
//             TextField(
//               controller: _emailController,
//               decoration: InputDecoration(labelText: 'Email'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 _insertUser();
//               },
//               child: Text('Save'),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: FutureBuilder<List<User>>(
//                 future: dbHelper.getUsers(),
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return CircularProgressIndicator();
//                   } else if (snapshot.hasError) {
//                     return Text('Error: ${snapshot.error}');
//                   } else {
//                     return ListView.builder(
//                       itemCount: snapshot.data!.length,
//                       itemBuilder: (context, index) {
//                         return ListTile(
//                           title: Text(snapshot.data![index].name),
//                           subtitle: Text(snapshot.data![index].email),
//                         );
//                       },
//                     );
//                   }
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _insertUser() async {
//     String name = _nameController.text;
//     String email = _emailController.text;
//
//     if (name.isNotEmpty && email.isNotEmpty) {
//       User newUser = User(name: name, email: email, id: 1);
//       await dbHelper.insertUser(newUser);
//       setState(() {
//         _nameController.clear();
//         _emailController.clear();
//       });}
//     }
// }