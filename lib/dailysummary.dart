import 'package:flutter/material.dart';
import 'package:nfc/Db/db.dart';
import 'package:nfc/colors.dart';
import 'package:nfc/common.dart';
import 'package:nfc/dailycounthistory.dart';
import 'package:nfc/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';


class DailySummary extends StatefulWidget {
  const DailySummary({super.key});

  @override
  State<DailySummary> createState() => _DailySummaryState();
}

class _DailySummaryState extends State<DailySummary> {



  late Future<List<Meal>> _meals;

  late Future<List<Meal>> _mealscount;



  @override
  void initState() {
    super.initState();
    _getMeals();
    _getMealsCount();
  }

  Future<void> _getMeals() async {
    setState(() {
      _meals = DBHelper.meals();
    });
  }
  Future<void> _getMealsCount() async {
    setState(() {
      _mealscount = DBHelper.getMealsCountByDate(
          DateFormat('MMM d, yyyy').format(selectedDate)
      );
    });
  }
  
  
  
  
//new
  //Future<void> _filterMealsByDate(DateTime selectedDate) async{
   // final List<Meal> filterMeals = await DBHelper.meals();
   // setState(() {
   //   _meals = filteredMeals.where((meal) => meal.date == DateFormat('yyyy-MM-dd').format(selectedDate)).toList();
  //  });
 // }





  Color getColor(Set<MaterialState> states){
    return Colors.grey;
  }



  //date

  DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context) async{
     DateTime? picked = await showDatePicker(context: context,
       initialDate: selectedDate,
     //  firstDate: DateTime.now().subtract(Duration(days: 1)),
     //  lastDate: DateTime.now(),
         firstDate: DateTime(DateTime.now().year, 1,1),
         lastDate: DateTime.now()
     );
    if(picked != null && picked != selectedDate)setState(() {
      selectedDate = picked;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            decoration: baseBackgroundDecoration,
            padding: EdgeInsets.only(
                top: 70.0, left: 30.0, right: 30.0, bottom: 30.0),
            child: Column(
              //  crossAxisAlignment: CrossAxisAlignment.start,

              children: <Widget>[


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 20,
                      width: 30,
                      child: GestureDetector(
                          onTap: (){
                              Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios,color: Colors.white,)),
                    ),
                    Container(
                        width: 250,
                        child: Center(child: Text("Daily Count History",style: TextStyle(color: Colors.white,fontSize: 20),))),
                    Container(
                      height: 30,
                      width: 35,
                    ),
                  ],
                ),

                SizedBox(
                  height: 40,
                ),

                GestureDetector(
                  onTap: (){
                    _selectDate(context);
                  },
                  child: Container(
                    height: MediaQuery.of(context).size.height / 13,
                    width: MediaQuery.of(context).size.width / 1,

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                         Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Colors.black,
                                ),
                                borderRadius: BorderRadius.all(Radius.circular(10))
                            ),
                            //  color: Colors.brown.shade50,
                            padding: const EdgeInsets.all(5),
                            height:
                            MediaQuery.of(context).size.height / 16.06,
                            width: MediaQuery.of(context).size.width / 1.18,
                            child: Padding(
                              padding: EdgeInsets.only(top: MediaQuery.of(context).size.height/216.5,bottom: 0),
                              child: TextField(
                                // controller: pickUpdateController,
                                //editing controller of this TextField
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: MediaQuery.of(context).size.height/173.2,
                                      horizontal: MediaQuery.of(context).size.width/27.4
                                  ),
                                  border: InputBorder.none,
                                  hintText: 'Select Date',

                                  suffixIcon: Padding(
                                      padding: const EdgeInsetsDirectional.all(8.0),
                                      child: Image.asset('images/app_images/date.png'))

                                ),
                                readOnly: true,

                                // when true user cannot edit text

                              ),
                            ),
                          ),


                      ],
                    ),
                  ),
                ),



              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.only(top: 1),
                child: Container(
                  color: Colors.white,
                  width: MediaQuery.of(context).size.width,
                  child: FutureBuilder<List<Meal>>(
                  //future: _meals,

                    future: _mealscount,

                  builder: (context, snapshot) {


                  String serialnum = snapshot.data!.length.toString();


                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text('Error: ${snapshot.error}'),
                      );
                    } else {
                      return SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            headingRowColor: MaterialStateColor.resolveWith((states) => Colors.black12),
                            border: TableBorder(
                              top: BorderSide(color: Colors.black,width: 0.5),
                              bottom: BorderSide(color: Colors.black,width: 0.5),
                              left: BorderSide(color: Colors.black,width: 0.5),
                              right: BorderSide(color: Colors.black,width: 0.5),
                              horizontalInside: BorderSide(color: Colors.black,width: 0.5),
                              verticalInside: BorderSide(color: Colors.black,width: 0.5)
                            ),

                            columns: <DataColumn>[
                              DataColumn(label: Text('Sr.',style: TextStyle(fontSize: MediaQuery.of(context).size.width/51),)),
                              DataColumn(label: Text('Date',style: TextStyle(fontSize: MediaQuery.of(context).size.width/51),)),
                              DataColumn(label: Text('Time',style: TextStyle(fontSize: MediaQuery.of(context).size.width/51),)),
                              DataColumn(label: Text('Card NO',style: TextStyle(fontSize: MediaQuery.of(context).size.width/51),)),
                              DataColumn(label: Text('Meal Type',style: TextStyle(fontSize: MediaQuery.of(context).size.width/51),)),
                            ],
                            rows:
                            snapshot.data!.map((item) {



                              String mealname = "";

                              String srnum = (snapshot.data!.indexOf(item)+1).toString();

                              if(item.mealType == 'Lunch'){
                                  mealname = "Lunch";
                              }
                              else{
                                  mealname = "Dinner";
                              }

                              return DataRow(
                                  cells: <DataCell>[
                                    DataCell(Text(srnum,style: TextStyle(fontSize: MediaQuery.of(context).size.width/51))),
                                    DataCell(Text(item.date,style: TextStyle(fontSize: MediaQuery.of(context).size.width/51))),
                                    DataCell(Text(item.time,style: TextStyle(fontSize: MediaQuery.of(context).size.width/51))),
                                    DataCell(Text(item.count,style: TextStyle(fontSize: MediaQuery.of(context).size.width/51))),
                                    DataCell(Text(mealname,style: TextStyle(fontSize: MediaQuery.of(context).size.width/51))),
                                  ]);
                            }).toList(),
                          ),
                        ),
                      );

                    }
                  },
                ),
                      ),
              ),
            )
          ),

          Container(
              height: 80,
              width: MediaQuery.of(context).size.width/1,
              padding: const EdgeInsets.only(top: 10,left: 10,bottom: 10,right: 10),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  primary: AppColors.backgaa, //background color of button
                  side: BorderSide(width:3, color: AppColors.backgaa), //border width and color
                  shape: RoundedRectangleBorder( //to set border radius to button
                      borderRadius: BorderRadius.circular(10)
                  ),

                ),
                child: const Text('NEXT',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                onPressed: () {
                  // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SensorsScreen()));
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                },
              )
          ),

        ],
      ),
    );
  }
}



