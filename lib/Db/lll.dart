// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:nfc/Db/db.dart';
// // Import your database helper class
//
//
//
// class MealInputPage extends StatefulWidget {
//   @override
//   _MealInputPageState createState() => _MealInputPageState();
// }
//
// class _MealInputPageState extends State<MealInputPage> {
//   final TextEditingController _dateController = TextEditingController();
//   final TextEditingController _mealTypeController = TextEditingController();
//   final TextEditingController _countController = TextEditingController();
//
//   void _saveMeal() {
//     String date = _dateController.text;
//     String mealType = _mealTypeController.text;
//     int count = int.tryParse(_countController.text) ?? 0;
//
//     if (date.isNotEmpty && mealType.isNotEmpty && count > 0) {
//       DBHelper.insertMeal(Meal(
//         mealType: mealType,
//         count: '',
//         date: date,
//       ));
//
//       // Clear text fields after saving
//       _dateController.clear();
//       _mealTypeController.clear();
//       _countController.clear();
//     } else {
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: Text('Error'),
//           content: Text('Please enter valid input.'),
//           actions: [
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Meal Input'),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             TextField(
//               controller: _dateController,
//               decoration: InputDecoration(labelText: 'Date (YYYY-MM-DD)'),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: _mealTypeController,
//               decoration: InputDecoration(labelText: 'Meal Type'),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: _countController,
//               decoration: InputDecoration(labelText: 'Count'),
//               keyboardType: TextInputType.number,
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: (){
//                 _saveMeal();
//                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MealListPage()));
//               },
//               child: Text('Save'),
//
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class MealListPage extends StatefulWidget {
//   @override
//   _MealListPageState createState() => _MealListPageState();
// }
//
// class _MealListPageState extends State<MealListPage> {
//   late Future<List<Meal>> _meals;
//
//   @override
//   void initState() {
//     super.initState();
//     _getMeals();
//   }
//
//   Future<void> _getMeals() async {
//     setState(() {
//       _meals = DBHelper.meals();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Meal List'),
//       ),
//       body: FutureBuilder<List<Meal>>(
//         future: _meals,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(
//               child: CircularProgressIndicator(),
//             );
//           } else if (snapshot.hasError) {
//             return Center(
//               child: Text('Error: ${snapshot.error}'),
//             );
//           } else {
//             return DataTable(
//               columns: <DataColumn>[
//                 DataColumn(label: Text('Meal Type')),
//                 DataColumn(label: Text('Count')),
//                 DataColumn(label: Text('Date')),
//               ],
//               rows:
//               snapshot.data!.map((item) {
//                 return DataRow(
//                     cells: <DataCell>[
//                   DataCell(Text(item.mealType)),
//                   DataCell(Text(item.count.toString())),
//                   DataCell(Text(item.date)),
//                 ]);
//               }).toList(),
//             );
//
//           }
//         },
//       ),
//     );
//   }
// }