// ignore_for_file: file_names

import 'package:flutter/material.dart';
//import 'package:lansio/View/ChatPage.dart';
import 'package:lansio/View/Contractor/Contractor_Profile.dart';
import 'package:lansio/View/Contractor/Contractor_Request_Page.dart';
import 'package:lansio/View/Contractor/Current_Contracts.dart';
import 'package:lansio/View/Contractor/contractor_Notification.dart';
//import 'package:lansio/View/ExplorePage.dart';
//import 'package:lansio/View/HomePage.dart';
import 'package:lansio/View/Menu_Drawer.dart';
//import 'package:lansio/View/ProfilePage.dart';

class ContractorBottomNavigation extends StatefulWidget {
  const ContractorBottomNavigation({super.key});

  @override
  State<ContractorBottomNavigation> createState() =>
      _ContractorBottomNavigationState();
}

class _ContractorBottomNavigationState
    extends State<ContractorBottomNavigation> {
  List<String> title = [
    "Current Contracts",
    "Client's Request",
    "Notification",
    "Profile",
  ];
  int currentSelectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // drawer: MenuDrawer(),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: AppBar(
            centerTitle: true,
            title: Text(
              title[currentSelectedIndex],
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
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
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.notification_add_outlined,
                  size: 25,
                  fontWeight: FontWeight.w500,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return ContractorNotification();
                      },
                    ),
                  );
                },
              ),
              Padding(padding: EdgeInsets.only(right: 20)),
            ],
          ),
        ),
      ),
      body: pages(currentSelectedIndex),
      bottomNavigationBar: ClipRRect(
        // borderRadius: BorderRadiusGeometry.circular(30),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color.fromARGB(255, 118, 222, 98),
          currentIndex: currentSelectedIndex,
          selectedItemColor: const Color.fromARGB(255, 1, 99, 4),
          unselectedItemColor: const Color.fromARGB(255, 131, 131, 131),
          onTap: (value) {
            currentSelectedIndex = value;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 30),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.request_page_outlined, size: 30),
              label: "Request",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined, size: 30),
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
        return CurrentContracts();

      case 1:
        return ClientRequestScreen();

      case 2:
        return ContractorNotification();

      case 3:
        return ContractorProfileScreen();
    }
  }
}
