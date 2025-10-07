import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firecourse/constants/app_color.dart';
import 'package:firecourse/view/screens/mainhome/habithome.dart';
import 'package:flutter/material.dart';

import '../add_habit_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }



  final List<Widget> _pages = [
    Habithome(),
    Center(child: Text("Calendar")),
    Addhabitscreen(),
    Center(child: Text("Guides")),
    Center(child: Text("Insights")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
        body:_pages[_currentIndex]
            ,
      floatingActionButtonLocation:FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(

        backgroundColor: Colors.amber,
        child: Icon(Icons.add, color: AppColor.walnut),
    onPressed: () {
    setState(() {
    _currentIndex = 2;
    });
    },

    ),

    bottomNavigationBar: BottomAppBar(
    shape: CircularNotchedRectangle(),
    notchMargin: 8,
    child: BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    backgroundColor: AppColor.dun,
    selectedItemColor: Colors.white,
    unselectedItemColor: AppColor.walnut,
    currentIndex: _currentIndex,
    onTap: (index) {
    setState(() {
    _currentIndex = index;
    });
    },
    items: [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Calendar"),
    BottomNavigationBarItem(icon: SizedBox.shrink(), label: ""),
    BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Guides"),
    BottomNavigationBarItem(icon: Icon(Icons.insights), label: "Insights"),
    ],
    ),
    ),
    );
  }
}