import 'package:flutter/material.dart';
//import 'package:nfc/Db/db.dart';
import 'package:nfc/Db/dbtwo.dart';
import 'package:nfc/colors.dart';
import 'package:nfc/common.dart';
import 'package:nfc/dailycounthistory.dart';
import 'package:nfc/dailysummary.dart';
import 'package:nfc/homescreen.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DailyCountHistory extends StatefulWidget {
  const DailyCountHistory({super.key});

  @override
  State<DailyCountHistory> createState() => _DailyCountHistoryState();
}

class _DailyCountHistoryState extends State<DailyCountHistory> {



  late Future<List<MealNew>> _meals;


  late Future<List<MealNew>> _mealsdate;


  @override
  void initState() {
    super.initState();
    _getMealsNew();
    _getMealsNewWithDate();
  }

  Future<void> _getMealsNew() async {
    setState(() {
      _meals = DBHelperTwo.mealsnew();
    });
  }


  String? format;

  Future<void> _getMealsNewWithDate() async {
    setState(() {
      _mealsdate = DBHelperTwo.getMealsSummaryByDate(
        DateFormat('MMM d, yyyy').format(selectedDate)
        //  format ?? ''
      //'Mar 18, 2024'
      );
    });
  }


  Color getColor(Set<MaterialState> states){
    return Colors.grey;
  }




  //date

  DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context) async{
    DateTime? picked = await showDatePicker(context: context,
        initialDate: selectedDate,
        //firstDate: DateTime.now(),
        //firstDate: DateTime.now().subtract(Duration(days: 15)),
        firstDate: DateTime(DateTime.now().year, 1,1),
        lastDate: DateTime.now()
    );
    if(picked != null && picked != selectedDate)
     {
       setState(() {
         selectedDate = picked;
          _getMealsNewWithDate();
         print('selected date mthod: $selectedDate');
       });
     }
  }

  String? touch = "false";

  @override

  Widget build(BuildContext context) {


    format = DateFormat('MMM d, yyyy').format(selectedDate);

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
                    InkWell(
                      onTap: (){
                        print('formatttt : $format');
                      },
                      child: Container(
                          width: 250,
                          child: Center(child: Text("Daily Summary",style: TextStyle(color: Colors.white,fontSize: 20),))),
                    ),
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
                    print('formatttt : $format');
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
                            height: MediaQuery.of(context).size.height / 16.06,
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
                                  hintText: '$format',

                                 suffixIcon:
                                     InkWell(
                                       onTap: (){
                                         _selectDate(context);
                                       },
                                       child: Padding(
                                           padding: const EdgeInsetsDirectional.all(8.0),
                                           child: Image.asset('images/app_images/date.png')),
                                     )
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
                  padding: EdgeInsets.only(top: 1,bottom: 5),
                  child: Container(
                    color: Colors.white,
                    width: MediaQuery.of(context).size.width,

                    child: FutureBuilder<List<MealNew>>(

                    //  future: _meals,
                      //future: DBHelperTwo.getMealsSummaryByDate(selectedDate.toString()),
                     future: _mealsdate,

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
                          return ListView.builder(
                              //  reverse: true,
                                itemCount: snapshot.data!.length,
                                itemBuilder: (context,index){
                                  return  Column(
                                    children: [

                                   SizedBox(height: 3,),

                                    GestureDetector(
                                      onTap: (){
                                      //  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 20,right:20),
                                        child: Container(
                                          height: MediaQuery.of(context).size.height/6.6,
                                          width: MediaQuery.of(context).size.width,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.greenAccent
                                            ),
                                            borderRadius: BorderRadius.all(Radius.circular(30))
                                          ),
                                          child: Column(
                                            children: [

                                              Row(
                                                children: [

                                                  Column(
                                                    children: [


                                                      if(snapshot.data![index].mealType == 'Lunch')
                                                      Padding(
                                                        padding: EdgeInsets.only(left: 15,top: 20),
                                                        child: Container(

                                                          height: MediaQuery.of(context).size.height/10.8,
                                                          width: MediaQuery.of(context).size.width/5.1,
                                                          decoration: BoxDecoration(
                                                           //   color: Colors.pink.shade100,
                                                              border: Border.all(
                                                                color: Colors.white,
                                                              ),
                                                              borderRadius: BorderRadius.circular(10),
                                                              image: DecorationImage(
                                                                  image: AssetImage('images/app_images/lunch.png')
                                                              )
                                                          ),
                                                        ),
                                                      )
                                                      else
                                                        Padding(
                                                          padding: EdgeInsets.only(left: 15,top: 20),
                                                          child: Container(
                                                            height: MediaQuery.of(context).size.height/10.8,
                                                              width: MediaQuery.of(context).size.width/5.1,
                                                            decoration: BoxDecoration(
                                                             // color: Colors.white,
                                                              border: Border.all(
                                                                color: Colors.white
                                                              ),
                                                              borderRadius: BorderRadius.circular(10),
                                                              image: DecorationImage(
                                                                image: AssetImage('images/app_images/dinner.png')
                                                              )
                                                            ),
                                                          ),
                                                        ),

                                                    ],
                                                  ),
                                                  SizedBox(width: 10,),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [

                                                      SizedBox(height: 10,),
                                                      Text(snapshot.data![index].mealType,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                                                      SizedBox(height: 7,),
                                                      Text('Total Count: ${snapshot.data![index].count}'),
                                                      SizedBox(height: 5,),
                                                      Row(
                                                        children: [
                                                          Icon(Icons.camera_alt),
                                                          SizedBox(width: 5,),
                                                          Text(snapshot.data![index].date),
                                                        ],
                                                      )


                                                    ],
                                                  ),
                                                  SizedBox(width: MediaQuery.of(context).size.width/4,),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: [
                                                      SizedBox(height: 30,),

                                                      if(touch == "true")
                                                       Container(
                                                        color: Colors.black,
                                                        height: 20,
                                                        width: 20,
                                                        child: Image.asset('images/app_images/doneic.png',fit: BoxFit.cover,),
                                                      ),

                                                      SizedBox(
                                                        height: 30,
                                                      ),

                                                        GestureDetector(
                                                            onTap: (){
                                                              touch = "true";
                                                            },
                                                            child: Icon(Icons.send,color: Colors.blue,size: 20,)),

                                                      SizedBox(height: 3,),

                                                    ],
                                                  )


                                                ],
                                              ),

                                              SizedBox(height: 3,),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                      SizedBox(height: 10,),

                                   ],);
                                }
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
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DailySummary()));
                },
              )
          ),

        ],
      ),
    );
  }
}



