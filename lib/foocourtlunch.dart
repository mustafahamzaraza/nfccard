import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:nfc/Db/db.dart';
import 'package:nfc/Db/dbtwo.dart';
import 'package:nfc/common.dart';
import 'package:nfc/dailycounthistory.dart';
import 'package:nfc/dailysummary.dart';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';
import 'package:intl/intl.dart';


class FoodDashLunch extends StatefulWidget {


  final date;

  const FoodDashLunch({
    @required this.date,

    Key? key,
  }) : super(key: key);

  @override
  State<FoodDashLunch> createState() => _FoodDashLunchState();
}

class _FoodDashLunchState extends State<FoodDashLunch> {

  String distributionType = '';
  String tapResult = '';
  Set<String> tappedCards = {};
  int totalDistributionCount = 0;
  String? currentDate;
  String? distributionDate;
  String? idcard;
  int? recordlength;
  var counter = 0;


  DateTime current = DateTime.now().subtract(Duration(days: 1));


  var biryani = 0;


  @override
  void initState() {
    super.initState();

    Timer.periodic(

      Duration(seconds: 3),(timer){
          newOne();
       }
    );

    Timer.periodic(
        Duration(seconds: 1),(timer){
      Timeget();
        ccc();
    }
    );


  }






  void newOne() async{
    NFCTag tag = await FlutterNfcKit.poll();
    recordTap(tag.id);

  }


  void recordTap(String cardUid) {

    // Check if the card has already been tapped for the specific meal
    if (tappedCards.contains(cardUid)) {
      biryani = 1;
     showDialog(context: context, builder: (BuildContext context) => _dialogcardalreadytapped(context));
      // showDialog(
      //   context: this.context,
      //   builder: (context) => AlertDialog(
      //     title: Text('Warning'),
      //     content: Text('Card has already been tapped for $distributionType.'),
      //     actions: <Widget>[
      //       TextButton(
      //         onPressed: () {
      //           Navigator.of(context).pop();
      //         },
      //         child: Center(child: Text('OK')),
      //       ),
      //     ],
      //   ),
      // );
      return;
    }

    // Record the tap
    currentDate = DateTime.now().toString();
   // distributionDate = DateTime.now().toLocal().toString();
   
    //formattedDate = DateFormat('MMM d, yyyy').format(now);

    //formattedDate = DateFormat('dd/MM/yy').format(widget.date);





    String tapRecord = 'Food Distribution Date: $distributionDate\n'
        'Card UID: $cardUid\n'
        'Date-time for Tap: $currentDate\n'
        'Meal Type: Lunch';

    // Update the UI
    setState(() {
      tapResult += tapRecord;
      tappedCards.add(cardUid);
      totalDistributionCount++;
      idcard = cardUid;
      counter++;
      formattedDate;
      timefordb;
      _saveMeal();
    });
  }


  void dayMethod(){
    setState(() {
      DateTime now = DateTime.now();
      if(now.day != current.day){
        tappedCards.clear();
        current = now;
      }
    });
  }


  String? timefordb;

  void Timeget(){
    DateTime nowTime = DateTime.now();
    timefordb = DateFormat('HH:mm:ss').format(nowTime);
    print(timefordb);
  }




  DateTime now = DateTime.now();
  String formattedDate = '';
  var a;
  TextEditingController requirementController = TextEditingController();
  Color _containeroneColor = Colors.black;
  Color _containertwoColor = Colors.black;


  void _saveMeal() {
    String date = widget.date;
    String mealType = 'Lunch';
    String cardid =  idcard ?? '';
    DateTime teatime = DateTime.now();
    String timed = timefordb ?? DateFormat('HH:mm:ss').format(teatime);

    if (date.isNotEmpty && mealType.isNotEmpty && cardid.isNotEmpty) {
      DBHelper.insertMeal(
          Meal(
              mealType: mealType,
              count: cardid,
              date: date,
              time: timed
      ));

      date = " ";
      mealType = " ";
      cardid = " ";
      timefordb = " ";
      formattedDate = " ";
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error'),
          content: Text('Please enter valid input.'),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _saveMealSummary() {
    String date = widget.date;
    String mealType = 'Lunch';
    String cardid =  counter.toString() ?? '';

    DateTime tentime = DateTime.now();

    String timed = timefordb ?? DateFormat('HH:mm:ss').format(tentime);

    if (date.isNotEmpty && mealType.isNotEmpty && cardid.isNotEmpty) {
      DBHelperTwo.insertMeal(
          MealNew(
              mealType: mealType,
              count: cardid,
              date: date,
              time: timed
          ));

      date = '';
      mealType = '';
      cardid = '';
      timed = '';
      formattedDate = '';
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error'),
          content: Text('Please enter valid input.'),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  AssetImage _image = AssetImage('images/app_images/notstarted.png');


  void ccc(){
    if(counter == 1){
      _image = AssetImage('images/app_images/doneic.png');
    }
    if(biryani == 1){
      _image = AssetImage('images/app_images/notstarted.png');
    }
  }


  // String ccc(){
  //   if(counter > 0){
  //     return "images/app_images/doneic.png";
  //   }
  //   else{
  //     return "images/app_images/notstarted.png";
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    //setState(() {
      //formattedDate = DateFormat('MMM d, yyyy').format(now);
    //});

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            decoration: baseBackgroundDecoration,
            padding: EdgeInsets.only(
                top: 70.0, left: 30.0, right: 30.0, bottom: 20.0),
            child: Column(
              //  crossAxisAlignment: CrossAxisAlignment.start,

              children: <Widget>[


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 30,
                      width: 35,
                      child: GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios,color: Colors.white,)),
                    ),
                    Container(
                        width: 250,
                        child: Center(child: Text("Food Court",style: TextStyle(color: Colors.white,fontSize: 20),))),
                    Container(
                      height: 50,
                      width: 50,
                     
                    ),
                  ],
                ),

                SizedBox(
                  height: 20,
                ),



              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              //  decoration: baseBackgroundDecoration,
              child: CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Column(children: [


                      Container(
                          padding: EdgeInsets.only(top: 20,bottom: 20),
                          alignment: Alignment.center,
                          child: Text(widget.date ?? '',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),)),


                          GestureDetector(
                            onTap: (){
                              setState(() {

                              });

                            },
                            child: Container(
                                alignment: Alignment.center,
                                height: 150,
                                width: MediaQuery.of(context).size.width/2,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.greenAccent,
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                ),
                                child: Center(
                                  child: Column(
                                    children: [

                                      SizedBox(
                                        height: 30,
                                      ),
                                      Container(
                                        height: 65,
                                        width: 65,
                                        decoration: BoxDecoration(
                                            color: Colors.pink.shade100,
                                            border: Border.all(
                                              color: Colors.white,
                                            ),
                                            borderRadius: BorderRadius.circular(10),
                                            image: DecorationImage(
                                                image: AssetImage('images/app_images/lunch.png')
                                            )
                                        ),
                                      ),

                                      SizedBox(
                                        height: 15,
                                      ),
                                      Text("Lunch",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w400),)
                                    ],
                                  ),
                                )
                            ),

                          ),



                      SizedBox(
                        height: 30,
                      ),

                      Container(
                        alignment: Alignment.center,
                        child: Text("$counter",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      ),
                      SizedBox(height: 5,),
                      Container(
                        alignment: Alignment.center,
                        child: Text("Total Count",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15),),
                      ),

                      SizedBox(
                        height: 30,
                      ),




                      Container(
                        alignment: Alignment.center,
                        child: Text("${idcard ?? ''}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      ),
                      SizedBox(height: 5,),
                      Container(
                        child: Text("Card No.",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w400),),
                      ),


                      SizedBox(height: 40,),

                      Center(
                        child: GestureDetector(
                          onTap: (){},

                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: 50,
                            child: Image(
                              image: _image,
                              width: 35,
                              height: 35,
                            ),
                          ),

                        ),
                      ),


                      SizedBox(height: 40,),

                      Center(
                          child: GestureDetector(
                            onTap: (){



                              showDialog(context: context, builder: (BuildContext context) => _dialogfinishtag(context));

                             // _dialogfinishtag(context);

                            //  _saveMealSummary();
                            //  FlutterNfcKit.finish();
                            //  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DailyCountHistory()));

                              },
                            child: Container(
                              color: Colors.white,
                              height: 130,
                              width: 130,
                              child: Image.asset('images/app_images/end.png',fit: BoxFit.cover,),
                            ),
                          )
                      ),
                    ],),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }





  Widget _dialogcardalreadytapped(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      backgroundColor: Colors.transparent,
      child: Stack(
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(left: 20, top: 65, right: 20, bottom: 20),
            margin: EdgeInsets.only(top: 45),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[

                Text(
                  "Already Tapped",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 10,
                ),
                Center(child: Text("Sounds Already Tapped"),),
                SizedBox(
                  height: 15,
                ),

                Center(
                  child: Container(
                    width: 80,
                    margin: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.all(10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 5),
                        child: Text(
                          "Ok",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),

          Positioned(
              top: 50,
              right: 10,
              child: GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.close))
          ),


          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: 25,
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(45)),
                child: Image.asset("images/app_images/tapicon.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dialogfinishtag(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      backgroundColor: Colors.transparent,
      child: Stack(
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(left: 20, top: 65, right: 20, bottom: 20),
            margin: EdgeInsets.only(top: 45),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[

                Text(
                  "Are you sure",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 10,
                ),
                Center(child: Text("you want to end the session?"),),
                SizedBox(
                  height: 15,
                ),

                Center(
                  child: Container(
                    width: 80,
                    margin: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.all(10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: () {
//saves data in count summary page
                        _saveMealSummary();

                        //Future.delayed(Duration(seconds: 2),(){
                          FlutterNfcKit.finish();
                        //});
                        //Future.delayed(Duration(seconds: 3),(){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DailyCountHistory()));
                      //  });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 5),
                        child: Text(
                          "Ok",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),

          Positioned(
              top: 50,
              right: 10,
              child: GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.close))
          ),


          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: 25,
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(45)),
                child: Image.asset("images/app_images/lunch.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }



}
