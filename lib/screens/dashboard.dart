

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_app/screens/play.dart';

import 'account.dart';
import 'cart.dart';
import 'categories.dart';
import 'home.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}



class _DashboardState extends State<Dashboard> {
  int currentIndex = 0;
  int cartCount = 2;

  final List<Widget> pages = [
     Home(),
     Play(),
    Categories(),
    Account(),
    Cart(),
  ];


  Widget buildCartIcon() {
    return Stack(
      children: [
         Icon(Icons.shopping_cart_outlined,size: 30,),
        if (cartCount > 0)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints:  BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Text(
                '$cartCount',
                style:  TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
      ],
    );
  }


  @override
  Widget build(BuildContext context) {
    // Dynamic color logic
    bool isPlayPage = currentIndex == 1;
    Color navBarColor = isPlayPage ? Colors.black : Colors.white;
    Color selectedItemColor = isPlayPage ? Colors.white : Colors.blue;
    Color unselectedItemColor = isPlayPage ? Colors.white54 : Colors.black54;

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: navBarColor,
        type: BottomNavigationBarType.fixed,
        elevation: 5,
        selectedFontSize: 16,
        selectedItemColor: selectedItemColor,
        unselectedItemColor: unselectedItemColor,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items:  [
          BottomNavigationBarItem(icon: Icon(Icons.home,size: 30,), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library_outlined,size: 30), label: 'Play'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view,size: 30), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline,size: 30), label: 'Account'),
          BottomNavigationBarItem(icon:buildCartIcon(), label: 'Cart'),
        ],
      ),
    );
  }
}



