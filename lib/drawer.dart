import 'dart:convert';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
//import 'package:nfc/auth.dart';
import 'package:nfc/colors.dart';
import 'package:nfc/contact.dart';
import 'package:nfc/dailycounthistory.dart';
import 'package:nfc/dailysummary.dart';
import 'package:nfc/homescreen.dart';
import 'package:nfc/privacy.dart';
import 'package:nfc/signin.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyDrawer extends StatefulWidget {


  const MyDrawer({Key? key}) : super(key: key);

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {


  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();


  bool isLoggedIn = true;

  @override
  void initState() {
    super.initState();
  }


  Future<String> _getName() async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString('name') ?? '';
  }



 // String phone = "+97466203915";

  _launchWhatsapp(String num) async {
    var whatsapp = num;
    var whatsappAndroid =Uri.parse("whatsapp://send?phone=$whatsapp&text=hello");
    if (await canLaunchUrl(whatsappAndroid)) {
      await launchUrl(whatsappAndroid);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("WhatsApp is not installed on the device"),
        ),
      );
    }
  }


  //void _launchURL() async {
    //final Uri params = Uri(
      //scheme: 'mailto',
     // path: 'info@webonixplatform.com',
    //);
    //String  url = params.toString();
    //if (await canLaunch(url)) {
    //  await launch(url);
   // } else {
   //   print( 'Could not launch $url');
   // }
 // }



  _launchMaps() async {
    const url = 'https://www.google.com/maps/place/Al+Sharqi+Holding+Group/@25.3128521,51.5190734,15z/data=!4m6!3m5!1s0x3e45c54e0c972bad:0x17805516a8d52986!8m2!3d25.3128521!4d51.5190734!16s%2Fg%2F11j4pmc7_8?entry=ttu';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }


  Future<void> logout() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    setState(() {
      isLoggedIn = false;
    });
  }


    Future<void> logoutUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
  }


  @override
  Widget build(BuildContext context) {


    return Drawer(

      child: FutureBuilder(
        future: _prefs,
        builder: (context,snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return CircularProgressIndicator();
          }
          else if(snapshot.hasData){

            
            
            final SharedPreferences preferences = snapshot.data!;
            final String name = preferences.getString('name') ?? '';
            final String email = preferences.getString('email') ?? '';
            final String photo = preferences.getString('photo') ?? '';
            final String phone = preferences.getString('phone') ?? '';

            String base64Image = photo;


                  return Column(children: <Widget>[

        DrawerHeader(
          child:
          Column(
            children: [
              SizedBox(
                height: 30,
              ),
              Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back_ios,color: Colors.white,))),
              SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  Column(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                              color: Colors.white
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          image: DecorationImage(
                            image: MemoryImage(base64Decode(base64Image),),
                           fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(name,style: TextStyle(fontSize: 20,color: Colors.white),),
                        SizedBox(width: 2,),
                        //Icon(Icons.circle_sharp,color: Colors.greenAccent,size: 15,),
                        SizedBox(width: 30,),
                        GestureDetector(
                          onTap: (){

                          },
                          child: Container(
                            height: 35,
                            width: 30,
                            child: Image.asset("images/app_images/logi.png"),
                          ),
                        ),
                      ],),

                      Text(email,style: TextStyle(fontSize: 12,color: Colors.white,fontWeight: FontWeight.w300),)
                    ],
                  ),
                ],
              )
            ],
          ),
          decoration: BoxDecoration(
            color: AppColors.backgb,
            image: DecorationImage(
              image: NetworkImage(
                "https://appmaking.co/wp-content/uploads/2021/08/android-drawer-bg.jpeg",
              ),
              fit: BoxFit.fill,
            ),
          ),
        ),


        Divider(color: Colors.white38,),
        SizedBox(height: 30,),

        ListTile(
          title: Text(
            'Home',
            style: TextStyle(fontSize: 17.0, color: Colors.white70,fontWeight: FontWeight.normal),
          ),
          leading: Container(
            height: 40,
            width: 40,
            child: Image.asset("images/app_images/house.png"),
          ),
          trailing: Wrap(
            spacing: 12, // space between two icons
            children: <Widget>[
              Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(new MaterialPageRoute(
                builder: (context) => HomeScreen()));
          },
        ),

        SizedBox(height: 10,),

        ListTile(
          title: Text(
            'Daily Count History',
            style: TextStyle(fontSize: 17.0, color: Colors.white70,fontWeight: FontWeight.normal),
          ),
          leading: Container(
            height: 40,
            width: 40,
            child: Image.asset("images/app_images/daily.png"),
          ),
          trailing: Wrap(
            spacing: 12, // space between two icons
            children: <Widget>[
              Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(new MaterialPageRoute(
                builder: (context) => DailySummary()));
          },
        ),
        SizedBox(height: 10,),

        ListTile(
          title: Text(
            'Daily Summary',
            style: TextStyle(fontSize: 17.0, color: Colors.white70,fontWeight: FontWeight.normal),
          ),
          leading: Container(
            height: 40,
            width: 40,
            child: Image.asset("images/app_images/summary.png"),
          ),
          trailing: Wrap(
            spacing: 12, // space between two icons
            children: <Widget>[
              Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(new MaterialPageRoute(
                builder: (context) => DailyCountHistory()));
          },
        ),
        SizedBox(height: 10,),

        ListTile(
          title: Text(
            'Terms & Conditions',
            style: TextStyle(fontSize: 18.0, color: Colors.white70,fontWeight: FontWeight.normal),
          ),
          leading: Container(
            height: 40,
            width: 40,
            child: Image.asset("images/app_images/terms.png"),
          ),
          trailing: Wrap(
            spacing: 12, // space between two icons
            children: <Widget>[
              Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(new MaterialPageRoute(
                builder: (context) => CommonWebView()));
          },
        ),
        SizedBox(height: 10,),

        ListTile(
          title: Text(
            'Contact Us',
            style: TextStyle(fontSize: 18.0, color: Colors.white70,fontWeight: FontWeight.normal),
          ),
          leading: Container(
            height: 40,
            width: 40,
            child: Image.asset("images/app_images/contact.png"),
          ),
          trailing: Wrap(
            spacing: 12, // space between two icons
            children: <Widget>[
              Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(new MaterialPageRoute(
                builder: (context) => CommonWebViewtwo()));
          },
        ),

        SizedBox(height: 30,),

        Row(
          //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(width: 10,),
            GestureDetector(
              onTap: (){
              logoutUser();
                //  logout();
               // Provider.of<AuthProvider>(context,listen: false).logout();
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignIn()));
              },
              child: Container(
                height: 50,
                width: 100,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white12,
                  ),

                ),
                child: Row(
                  children: [
                    SizedBox(width: 10,),
                    Container(
                      height: 20,
                      width: 20,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('images/app_images/bck.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Text("Log Out",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500),)
                  ],
                ),
              ),
            ),

            SizedBox(width: 5,),
            GestureDetector(
              onTap: ()async{

                final call = Uri.parse(phone);
                if(await canLaunchUrl(call)){
                  launchUrl(call);
                }else{
                  throw 'could not launch $call';
                }
              },
              child: Container(
                height: 50,
                width: 50,
//              decoration: BoxDecoration(
  //              border: Border.all(
    //              color: Colors.white38,
      //          ),

        //      ),
                child: Row(
                  children: [
                    SizedBox(width: 5,),
                    Container(
                      height: 50,
                      width: 45,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('images/app_images/phonecall.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
            SizedBox(width: 5,),
            GestureDetector(
              onTap: (){
                _launchWhatsapp("+97$phone");
              },
              child: Container(
                height: 50,
                width: 50,
               // decoration: BoxDecoration(
                 // border: Border.all(
                  //  color: Colors.white38,
                  //),

                //),
                child: Row(
                  children: [
                    SizedBox(width: 5,),
                    Container(
                      height: 50,
                      width: 45,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('images/app_images/wp.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 5,),

            GestureDetector(
              onTap: (){
                _launchMaps();
              },
              child: Container(
                height: 50,
                width: 50,
                // decoration: BoxDecoration(
                //   border: Border.all(
                //     color: Colors.white38,
                //   ),
                //
                // ),
                child: Row(
                  children: [
                    SizedBox(width: 5,),
                    Container(
                      height: 50,
                      width: 45,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('images/app_images/maps.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),




      ]);


            // return Column(
            //   children: [
            //
            //     SizedBox(height: 35,),
            //     DrawerHeader(child: Text(snapshot.data!,style: TextStyle(color: Colors.white),),
            //
            //     )
            //
            //   ],
            // );
          } else{
            return Text("error");
          }
        },
      ),


//       child: ListView(children: <Widget>[
//
//         DrawerHeader(
//           child:
//           Column(
//             children: [
//               SizedBox(
//                 height: 30,
//               ),
//               Align(
//                   alignment: Alignment.topLeft,
//                   child: InkWell(
//                       onTap: (){
//                         Navigator.pop(context);
//                       },
//                       child: Icon(Icons.arrow_back_ios,color: Colors.white,))),
//               SizedBox(
//                 height: 30,
//               ),
//               Row(
//                 children: [
//                   Column(
//                     children: [
//                       Container(
//                         height: 50,
//                         width: 50,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           border: Border.all(
//                               color: Colors.white
//                           ),
//                           borderRadius: BorderRadius.all(Radius.circular(10)),
//                           image: DecorationImage(
//                             image: AssetImage('images/app_images/ic_girl.png'),
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(width: 10,),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(children: [
//                         Text("Al Sharqi",style: TextStyle(fontSize: 25,color: Colors.white),),
//                         SizedBox(width: 2,),
//                         //Icon(Icons.circle_sharp,color: Colors.greenAccent,size: 15,),
//                         SizedBox(width: 30,),
//                         GestureDetector(
//                           onTap: (){
//
//                           },
//                           child: Container(
//                             height: 35,
//                             width: 30,
//                             child: Image.asset("images/app_images/logi.png"),
//                           ),
//                         ),
//                       ],),
//
//                       Text("it@alsharqiholding.qa",style: TextStyle(fontSize: 12,color: Colors.white,fontWeight: FontWeight.w300),)
//                     ],
//                   ),
//                 ],
//               )
//             ],
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.backgb,
//             image: DecorationImage(
//               image: NetworkImage(
//                 "https://appmaking.co/wp-content/uploads/2021/08/android-drawer-bg.jpeg",
//               ),
//               fit: BoxFit.fill,
//             ),
//           ),
//         ),
//
//
//         Divider(color: Colors.white38,),
//         SizedBox(height: 30,),
//
//         ListTile(
//           title: Text(
//             'Home',
//             style: TextStyle(fontSize: 17.0, color: Colors.white70,fontWeight: FontWeight.normal),
//           ),
//           leading: Container(
//             height: 40,
//             width: 40,
//             child: Image.asset("images/app_images/house.png"),
//           ),
//           trailing: Wrap(
//             spacing: 12, // space between two icons
//             children: <Widget>[
//               Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
//             ],
//           ),
//           onTap: () {
//             Navigator.of(context).push(new MaterialPageRoute(
//                 builder: (context) => HomeScreen()));
//           },
//         ),
//
//         SizedBox(height: 10,),
//
//         ListTile(
//           title: Text(
//             'Daily Count History',
//             style: TextStyle(fontSize: 17.0, color: Colors.white70,fontWeight: FontWeight.normal),
//           ),
//           leading: Container(
//             height: 40,
//             width: 40,
//             child: Image.asset("images/app_images/daily.png"),
//           ),
//           trailing: Wrap(
//             spacing: 12, // space between two icons
//             children: <Widget>[
//               Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
//             ],
//           ),
//           onTap: () {
//             Navigator.of(context).push(new MaterialPageRoute(
//                 builder: (context) => DailySummary()));
//           },
//         ),
//         SizedBox(height: 10,),
//
//         ListTile(
//           title: Text(
//             'Daily Summary',
//             style: TextStyle(fontSize: 17.0, color: Colors.white70,fontWeight: FontWeight.normal),
//           ),
//           leading: Container(
//             height: 40,
//             width: 40,
//             child: Image.asset("images/app_images/summary.png"),
//           ),
//           trailing: Wrap(
//             spacing: 12, // space between two icons
//             children: <Widget>[
//               Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
//             ],
//           ),
//           onTap: () {
//             Navigator.of(context).push(new MaterialPageRoute(
//                 builder: (context) => DailyCountHistory()));
//           },
//         ),
//         SizedBox(height: 10,),
//
//         ListTile(
//           title: Text(
//             'Terms & Conditions',
//             style: TextStyle(fontSize: 18.0, color: Colors.white70,fontWeight: FontWeight.normal),
//           ),
//           leading: Container(
//             height: 40,
//             width: 40,
//             child: Image.asset("images/app_images/terms.png"),
//           ),
//           trailing: Wrap(
//             spacing: 12, // space between two icons
//             children: <Widget>[
//               Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
//             ],
//           ),
//           onTap: () {
//             Navigator.of(context).push(new MaterialPageRoute(
//                 builder: (context) => CommonWebView()));
//           },
//         ),
//         SizedBox(height: 10,),
//
//         ListTile(
//           title: Text(
//             'Contact Us',
//             style: TextStyle(fontSize: 18.0, color: Colors.white70,fontWeight: FontWeight.normal),
//           ),
//           leading: Container(
//             height: 40,
//             width: 40,
//             child: Image.asset("images/app_images/contact.png"),
//           ),
//           trailing: Wrap(
//             spacing: 12, // space between two icons
//             children: <Widget>[
//               Icon(Icons.arrow_forward,size: 20,color: Colors.white70,),
//             ],
//           ),
//           onTap: () {
//             Navigator.of(context).push(new MaterialPageRoute(
//                 builder: (context) => CommonWebViewtwo()));
//           },
//         ),
//
//         SizedBox(height: 30,),
//
//         Row(
//           //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             SizedBox(width: 10,),
//             GestureDetector(
//               onTap: (){
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignIn()));
//               },
//               child: Container(
//                 height: 50,
//                 width: 100,
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: Colors.white12,
//                   ),
//
//                 ),
//                 child: Row(
//                   children: [
//                     SizedBox(width: 10,),
//                     Container(
//                       height: 20,
//                       width: 20,
//                       decoration: const BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage('images/app_images/bck.png'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 10,),
//                     Text("Log Out",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500),)
//                   ],
//                 ),
//               ),
//             ),
//
//             SizedBox(width: 5,),
//             GestureDetector(
//               onTap: ()async{
//
//                 final call = Uri.parse("tel:$phone");
//                 if(await launchUrl(call)){
//                   _launchURL();
//                 }else{
//                   throw 'could not launch $call';
//                 }
//               },
//               child: Container(
//                 height: 50,
//                 width: 50,
// //              decoration: BoxDecoration(
//   //              border: Border.all(
//     //              color: Colors.white38,
//       //          ),
//
//         //      ),
//                 child: Row(
//                   children: [
//                     SizedBox(width: 5,),
//                     Container(
//                       height: 50,
//                       width: 45,
//                       decoration: const BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage('images/app_images/phonecall.png'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(width: 5,),
//             GestureDetector(
//               onTap: (){
//                 _launchWhatsapp();
//               },
//               child: Container(
//                 height: 50,
//                 width: 50,
//                // decoration: BoxDecoration(
//                  // border: Border.all(
//                   //  color: Colors.white38,
//                   //),
//
//                 //),
//                 child: Row(
//                   children: [
//                     SizedBox(width: 5,),
//                     Container(
//                       height: 50,
//                       width: 45,
//                       decoration: const BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage('images/app_images/wp.png'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(width: 5,),
//
//             GestureDetector(
//               onTap: (){
//                 _launchMaps();
//               },
//               child: Container(
//                 height: 50,
//                 width: 50,
//                 // decoration: BoxDecoration(
//                 //   border: Border.all(
//                 //     color: Colors.white38,
//                 //   ),
//                 //
//                 // ),
//                 child: Row(
//                   children: [
//                     SizedBox(width: 5,),
//                     Container(
//                       height: 50,
//                       width: 45,
//                       decoration: const BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage('images/app_images/maps.png'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//           ],
//         ),
//
//
//
//
//       ]),
    );
  }



}
