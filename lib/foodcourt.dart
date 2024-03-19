import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:nfc/colors.dart';
import 'package:nfc/common.dart';
import 'package:nfc/dailycounthistory.dart';
import 'package:nfc/dailysummary.dart';
import 'package:nfc/drawer.dart';
import 'package:nfc/foocourtlunch.dart';
import 'package:nfc/foodcoutdinner.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

String radioButtonItemride = 'Self Driverr';
String radioButtonItemvehicle = 'Self Driverrddr';
String radioButtonItemac = 'Driverrddr';
int id = 11;
bool isSwitched = false;
String? xval;

var bookList = [
  "select category",
  "Two",
  "Three",
];

String selectBookVehicle = "select category";


class FoodDash extends StatefulWidget {
  @override
  State<FoodDash> createState() => _FoodDashState();
}




class _FoodDashState extends State<FoodDash> {



  String distributionType = '';


  TextEditingController pickController = TextEditingController();
  Color _containeroneColor = Colors.black;
  Color _containertwoColor = Colors.black;



  static const Color color1 = Color(0xFF0C3C60);
  static const Color color2 = Color(0xFFC4043F);


  Color mergeColor = Color.fromARGB(
    (color1.alpha + color2.alpha) ~/ 2,
    (color1.red + color2.red) ~/ 2,
    (color1.green + color2.green) ~/ 2,
    (color1.blue + color2.blue) ~/ 2,
  );


  DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context) async{
    DateTime? picked = await showDatePicker(context: context, initialDate: selectedDate,
      firstDate: DateTime.now().subtract(Duration(days: 1)),
      lastDate: DateTime.now(),);
    if(picked != null && picked != selectedDate) {
      setState(() {
      selectedDate = picked;
    });
    }
  }



   String? format;

  // format = DateFormat('MMM d, yyyy').format(now);

  GlobalKey<ScaffoldState> _scaffoldState = GlobalKey<ScaffoldState>();
  final _scaffoldKey = GlobalKey<ScaffoldState>();
//  final GlobalKey<ScaffoldState> _scaffoldkey = new GlobalKey<ScaffoldState>();




  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  @override
  Widget build(BuildContext context) {



  //  SharedPreferences? preferences;
    //String photo = preferences!.getString('photo') ?? '';
  //  String base64Image = photo ?? '';

    format = DateFormat('MMM d, yyyy').format(selectedDate);


    Color mergedColor = mergeColor ;

    return Scaffold(
      key: _scaffoldKey,
      drawer: Theme(
           data: Theme.of(context).copyWith(
             canvasColor: AppColors.backgb
           ),
          child: MyDrawer(

          )),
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
                    GestureDetector(
                      onTap: () => _scaffoldKey.currentState!.openDrawer(),
                      child: Container(
                        height: 30,
                        width: 35,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('images/app_images/ic_menunew.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        print('height: ${MediaQuery.of(context).size.height}');
                        print('width: ${MediaQuery.of(context).size.width}');
                      },
                      child: Container(
                          width: MediaQuery.of(context).size.width/1.64,
                          child: Center(child: Text("Dashboard",style: TextStyle(color: Colors.white,fontSize: 20),))),
                    ),
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white)
                       // ,borderRadius: BorderRadius.circular(10)
                      ),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          //border: Border.all(
                          //  color: Colors.white
                         // ),
                         // borderRadius: BorderRadius.all(Radius.circular(10)),
                        //  image: DecorationImage(
                          //  image: MemoryImage(base64Decode(base64Image)),
                           // fit: BoxFit.cover,
                          //),
                        ),
                        child: FutureBuilder(
                          future: _prefs,
                          builder: (context,snapshot) {
                            if(snapshot.connectionState == ConnectionState.waiting){
                              return CircularProgressIndicator();
                            }
                            else if(snapshot.hasData){
                              final SharedPreferences preferences = snapshot.data!;
                              final String photo = preferences.getString('photo') ?? '';
                              String base64Image = photo;
                              return Padding(
                                  padding: EdgeInsets.all(2),
                                  child: Image.memory(base64Decode(base64Image)));
                            } else{
                              return Text("error");
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: 20,
                ),

                GestureDetector(
                  child: Container(
                    height: MediaQuery.of(context).size.height / 13,
                    width: MediaQuery.of(context).size.width / 1,

                    // margin: EdgeInsets.only(
                   //     left: MediaQuery.of(context).size.width / 78.6,
                 //       right: MediaQuery.of(context).size.width / 78.6),
                   // color: Colors.brown.shade50,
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
                            padding: EdgeInsets.only(top: 4),
                            child: TextField(
                               controller: pickController,
                              //editing controller of this TextField
                              decoration: InputDecoration(
//                                        contentPadding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                                  border: InputBorder.none,
                                  hintText: '   $format',
                                suffixIcon: InkWell(
                                    onTap: (){
                                      _selectDate(context);
                                    },
                                    child: Padding(
                                        padding: const EdgeInsetsDirectional.all(8.0),
                                        child: Image.asset('images/app_images/date.png')))
                                //IconButton(
                                 // icon: Icon(Icons.calendar_month,color: Colors.black,),
                                 // onPressed: () {
                                //    _selectDate(context);
                                //  },
                               // ),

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
                        alignment: Alignment.topLeft,
                        child: Text("Select Food Court",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),)),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [


                        GestureDetector(
                          onTap: (){
                            setState(() {

                              distributionType = 'Lunch';

                            });
                            _containeroneColor = Colors.lightGreen;
                            _containertwoColor = Colors.black;
                          },
                          child: Container(
                              height: 150,
                              width: MediaQuery.of(context).size.width/2.6,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color: _containeroneColor,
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
                                      height: 60,
                                      width: 60,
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
                                      height: 10,
                                    ),
                                    Text("Lunch")
                                  ],
                                ),
                              )
                          ),

                        ),

                        SizedBox(width: 30,),

                        GestureDetector(
                          onTap: (){
                            setState(() {

                              distributionType = 'Dinner';

                            });
                            _containeroneColor = Colors.black;
                            _containertwoColor = Colors.lightGreen;
                          },
                          child: Container(
                              height: 150,
                              width: MediaQuery.of(context).size.width/2.6,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color: _containertwoColor,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(20)

                                  )
                              ),
                              child: Center(
                                child: Column(
                                  children: [
                                    SizedBox(height: 30,),
                                    Container(
                                      height: 60,
                                      width: 60,
                                      decoration: BoxDecoration(
                                          color: Colors.grey.shade200,
                                          border: Border.all(
                                            color: Colors.white
                                          ),
                                          borderRadius: BorderRadius.all(Radius.circular(10)),
                                          image: DecorationImage(
                                              image: AssetImage('images/app_images/dinner.png')
                                          )
                                      ),
                                    ),
                                    SizedBox(height: 10,),
                                    Text("Dinner"),
                                  ],
                                )
                              )
                          ),
                        ),

                        
                      ],
                    ),


                    SizedBox(height: 100,),

                    Center(
                        child: GestureDetector(
                          onTap: () {

                            if (distributionType.isNotEmpty && pickController.text == '') {


                              if(distributionType == 'Lunch') {

                                print('tapped');

                                showDialog(context: context, builder: (BuildContext context) => _dialogstartlunch(context));


                              //  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FoodDashLunch(date: format,)));
                              }

                              else{


                                showDialog(context: context, builder: (BuildContext context) => _dialogstartdinner(context));

                            //    Navigator.pushReplacement(context, MaterialPageRoute(builder: (contex) => FoodDashDinner(date:format)));
                              }

                            }
                            else {
                              // Show a message to select a meal type
                              showDialog(context: context, builder: (BuildContext context) => _dialogcardalreadytapped(context));
                            }



                            //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FoodDashLunch()));
                          },
                          child: Container(
                            color: Colors.white,
                            height: 130,
                            width: 130,
                            child: Image.asset('images/app_images/start.png',fit: BoxFit.cover,),
                          ),
                        )
                    )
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
                  "Warning!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 10,
                ),
                Text("Please select both Date"),

                Center(child: Text("and Meal type"),),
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
                        Navigator.pop(context);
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
                child: Image.asset("images/app_images/splashicon.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _dialogstartlunch(BuildContext context) {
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
                Center(child: Text("you want to start the session?"),),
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
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FoodDashLunch(
                          date: format,
                        )));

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
  Widget _dialogstartdinner(BuildContext context) {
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
                Center(child: Text("you want to start the session?"),),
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

                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FoodDashDinner(date: format)));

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
                child: Image.asset("images/app_images/dinner.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }


}
