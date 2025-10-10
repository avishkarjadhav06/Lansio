// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/Menu_Drawer.dart';
import 'package:lansio/View/Worker/Worker_HomePage.dart';
import 'package:lansio/View/Worker/Worker_Notification.dart';
import 'package:lansio/View/Worker/Worker_ProfilePage.dart';
import 'package:lansio/View/Worker/Worker_RequestPage.dart';

class WorkerBottomNavigation extends StatefulWidget {
  const WorkerBottomNavigation({super.key});

  @override
  State<WorkerBottomNavigation> createState() =>
      _ContractorBottomNavigationState();
}

class _ContractorBottomNavigationState
    extends State<WorkerBottomNavigation> {
  List<String> title = [
    "Current Contracts",
    "Client's Request",
    "Notification",
    "Profile"
  ];
  int currentSelectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuDrawer(),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: AppBar(
            centerTitle: true,
            title: Text(title[currentSelectedIndex],style: TextStyle(fontWeight: FontWeight.w600,color: Color.fromARGB(255, 255, 255, 255)),),
            // 1. Set the background color to transparent
            backgroundColor: Colors.transparent,
            // 2. Remove the shadow (elevation)
            elevation: 0,

            // 3. Use the flexibleSpace property for the gradient
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    Color.fromARGB(255, 90, 161, 75), // A light green
                    Color.fromARGB(255, 70, 227, 78), // A darker green
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: pages(currentSelectedIndex),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(30),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color.fromARGB(255, 190, 241, 163),
          currentIndex: currentSelectedIndex,
          selectedItemColor: const Color.fromARGB(255, 1, 99, 4),
          unselectedItemColor: const Color.fromARGB(255, 131, 131, 131),
          onTap: (value) {
            currentSelectedIndex = value;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.request_page_outlined, size: 30),
              label: "Request",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.notification_add_outlined, size: 30),
              label: "Notification",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_3_outlined, size: 30),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  pages(int currentSelectedIndex) {
    switch (currentSelectedIndex) {
      case 0:
        return WorkerHomePage();

      case 1:
        return WorkerRequestScreen();

      case 2:
        return WorkerNotification();

      case 3:
        return WorkerProfileScreen();
    }
  }
}
