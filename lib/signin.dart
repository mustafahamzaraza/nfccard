import 'package:flutter/material.dart';
import 'package:nfc/Dashboard/myprofile.dart';
import 'package:nfc/homescreen.dart';
import 'package:nfc/colors.dart';
import 'package:nfc/newnfc.dart';
import 'dart:async';
import 'dart:math';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController numberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool agree = false;


  bool _passwordVisible = false;


  String name = '';
  String phone = '';
  String photo = '';
  String email = '';
  String status = '';



  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();



  bool isLoggedIn = true;





  @override
  void initState() {
    _passwordVisible = false;
    //checkLoginStatus();

    // Timer.periodic(Duration(milliseconds: 10), (timer) {
    //   checkLoginStatus();
    //   print('value of isLogged in == $isLoggedIn');
    // });



  }


 //Future<void> checkLoginStatus() async{
     //SharedPreferences prefs = await SharedPreferences.getInstance();
     //setState(() {
    //   isLoggedIn = prefs.getBool('isLoggedIn') ?? true;
  //   });
// }



    Future<void> fetchUserProfile(String numb) async {
      final String apiUrl = 'https://erp.alsharqiholding.qa/food/api/user/profile';
      final Map<String, dynamic> requestBody = {
        "params": {
          "phone": numb,
          "device_token": "food_aha"
        }
      };

      try {

          Response response = await post(Uri.parse(apiUrl),
          body: jsonEncode(requestBody),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          }
          );

          final jsonResponse = json.decode(response.body);

        if (response.statusCode == 200) {


          String jsonString = response.body.toString();

          Map<String, dynamic> jsonData = jsonDecode(jsonString);
           name = jsonData['result']['name'];
           phone = jsonData['result']['phone'];
           email = jsonData['result']['email'];
           photo = jsonData['result']['photo'];

           status = jsonData['result']['status'];


           _saveData();

          // _saveName(context,name);


           if(status == '01'){


             //Provider.of<AuthProvider>(context,listen: false).login();


              //SharedPreferences prefs = await SharedPreferences.getInstance();
              //await prefs.setBool('isLoggedIn', true);
              //setState(() {
             //   isLoggedIn = true;
           //   });

             loginUser();
             Future.delayed(Duration.zero, () {
              // Navigator. ...
               Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
             });








           }
           else{

             var snackBar = SnackBar(
                        content: Text(status),
                        duration: Duration(seconds: 3),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);

             print('status $status');
           }

           print('name of user : $name number $phone email $email photo $photo');
           print('Response: ${response.body}');


        }


        else {

        }
      } catch (e) {
        // Handle exceptions
        print('Exception during API call: $e');
      }
    }




  Future<void> _saveName(BuildContext context,String name) async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString('name', name);
  }



  void _saveData() async{
    final SharedPreferences preferences = await _prefs;
    preferences.setString('name', name);
    preferences.setString('phone', phone);
    preferences.setString('email', email);
    preferences.setString('photo', photo);
  }

  Future<void> loginUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        //leading: IconButton(
        //  icon: Icon(Icons.arrow_back_ios, color: Colors.black),
        //  onPressed: () => Navigator.of(context).pop(),
       // ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(""),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/app_images/login.png"),
              //child: Image.asset('images/app_images/splash.png',fit: BoxFit.cover,),
            fit: BoxFit.cover
          )
        ),
        child: Padding(
            padding: EdgeInsets.only(left: 25,right: 25),
            child: ListView(
              children: <Widget>[


                SizedBox(
                  height: 100,
                ),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            alignment: Alignment.topLeft,
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              'Login',
                              style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),
                            )),
                        SizedBox(height: 5,),
                        Container(
                            alignment: Alignment.topLeft,
                            padding: const EdgeInsets.only(left: 10,right: 10),
                            child: Text(
                              'Welcome back!',
                              style: TextStyle(fontSize: 15,fontWeight: FontWeight.normal,color: Colors.white),
                            )),
                        Container(
                            alignment: Alignment.topLeft,
                            padding: const EdgeInsets.only(left: 10,right: 10,bottom: 10),
                            child:  Text(
                              'Please login to continue',
                              style: TextStyle(fontSize: 15,fontWeight: FontWeight.normal,color: Colors.white),
                            )),
                      ],
                    ),
                    Column(
                      children: [
                      Container(
                       //color: Colors.white,
                       height: 100,
                       width: 70,
                       child: Image.asset('images/app_images/splashicon.png',fit: BoxFit.cover,),
                       )
                      ],
                    )


                  ],
                ),


                SizedBox(height: 20,),

                Container(
                  height: 70,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10)
                    ),
                  ),

                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    controller: numberController,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(8)
                    ],
                    
                    //maxLength: 8,
                    decoration: InputDecoration(
                        labelText: 'Mobile Number',
                        border: InputBorder.none,
                        hintText: 'Your Mobile Number',
                      prefixIcon: Padding(
                          padding: const EdgeInsetsDirectional.all(8.0),
                          child: Image.asset('images/app_images/mobi.png'))

                    ),
                  ),
                ),

                SizedBox(height: 20,),

                Container(
                  height: 70,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.all(
                        Radius.circular(10)
                    ),
                  ),

                  child: TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(
                        labelText: 'Password',
                        border: InputBorder.none,
                        hintText: 'Enter Password',
                        suffixIcon: Padding(
                              padding: const EdgeInsetsDirectional.all(8.0),
                              child: Image.asset('images/app_images/eye.png',)),
                        prefixIcon: Padding(
                              padding: const EdgeInsetsDirectional.all(8.0),
                              child: Image.asset('images/app_images/lock.png')),
                    ),
                  ),
                ),






                SizedBox(height: 20,),



                //SizedBox(height: 20,),

                 Container(
                    height: 65,
                  //  padding: const EdgeInsets.only(top: 10,left: 10,bottom: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        primary: AppColors.backgaa, //background color of button
                        side: BorderSide(width:3, color: AppColors.backgaa), //border width and color
                         shape: RoundedRectangleBorder( //to set border radius to button
                             borderRadius: BorderRadius.circular(5)
                               ),

                      ),
                      child: const Text('LOGIN',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                      onPressed: () {

                         if(numberController.text == "" || passwordController.text == ""){

                         }

                         else{
                           fetchUserProfile(numberController.text);
                         }

                        },
                    )
                ),




              ],
            )
        ),
      ),
    );
  }
}
