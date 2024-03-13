 // import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nfc/homescreen.dart';
import 'package:nfc/signin.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}


class MyHomePage extends StatefulWidget {
  @override
  SplashScreenState createState() => SplashScreenState();
}
class SplashScreenState extends State<MyHomePage> {

  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(milliseconds: 10), (timer) {
      checkLoginStatus();
      print('value of isLogged in == $isLoggedIn');
    });
    initSharedPref();
  }
//xyz

  Future<void> checkLoginStatus() async{
  SharedPreferences prefs = await SharedPreferences.getInstance();
  setState(() {
     isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
     });
 }

  void initSharedPref() async{

    if(isLoggedIn == true){
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
     // setState(() {
        isLoggedIn = true;
     // });
      Future.delayed(Duration.zero, () {
        // Navigator. ...
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      });

    }


    else{

      Future.delayed(Duration.zero, () {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignIn()));
      });
    }


  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
       child: Image.asset('images/app_images/splash.png',fit: BoxFit.cover,),
    );
  }
}



