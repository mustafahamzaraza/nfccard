import 'package:flutter/material.dart';
import 'package:nfc/Dashboard/contactus.dart';
import 'package:nfc/Dashboard/more.dart';
import 'package:nfc/Dashboard/settings.dart';
import 'package:nfc/contact.dart';
import 'package:nfc/foodcourt.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  void navigationTapped(int page) {
    setState(() {
      _currentIndex = page;
    });
  }

    Future<void> logoutUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
  }

  @override
  Widget build(BuildContext context) {

    List<Widget> _allPages = [
      FoodDash(),
      CommonWebViewtwo(),
     // Settings(),
     // More(),
    ];

    return Scaffold(
     // drawer: MyDrawer(),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(top: 0,bottom: 10),
        child: SizedBox(
          height: 45,
          width: 45,
          child: FloatingActionButton(
            backgroundColor: Colors.white,
            elevation: 0,
            onPressed: () {
              Navigator.of(context).push(new MaterialPageRoute(
                  builder: (context) => HomeScreen()));
            },
            child: InkResponse(
              child: Image.asset("images/app_images/bottomic.png",fit: BoxFit.fill,),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // drawer: MyDrawer(),
      body: _allPages[_currentIndex],
      bottomNavigationBar: buildBottomNavigationBar(),
    );
  }

  BottomNavigationBar buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      fixedColor: Colors.black,
      currentIndex: _currentIndex,
      onTap: navigationTapped,
      items: const [
        BottomNavigationBarItem(
          icon: ImageIcon(AssetImage("images/app_images/profile.png"),),
          label: "My Profile",
        ),
         BottomNavigationBarItem(
           icon: ImageIcon(
             AssetImage("images/app_images/contact.png"),
           ),
           label: "Contact Us",
         ),
        // BottomNavigationBarItem(
        //     icon: ImageIcon(
        //       AssetImage("images/app_images/settings.png"),
        //     ),
        //     label: "Settings"
        //
        // ),
        // BottomNavigationBarItem(
        //     icon: ImageIcon(
        //       AssetImage("images/app_images/more.png"),
        //     ),
        //     label: "More"
        // ),
      ],
    );
  }
}


