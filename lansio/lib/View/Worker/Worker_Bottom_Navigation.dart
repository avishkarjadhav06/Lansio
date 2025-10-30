// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/Worker/Worker_HomePage.dart';
import 'package:lansio/View/Worker/Worker_Notification.dart';
import 'package:lansio/View/Worker/Worker_ProfilePage.dart';
import 'package:lansio/View/Worker/Worker_RequestPage.dart';

class WorkerBottomNavigation extends StatefulWidget {
  const WorkerBottomNavigation({super.key});

  @override
  State<WorkerBottomNavigation> createState() => _WorkerBottomNavigationState(); // FIXED: Correct class name
}

class _WorkerBottomNavigationState extends State<WorkerBottomNavigation> {
  // FIXED: Correct class name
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
      //drawer: MenuDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            00,
          ), // FIXED: Use BorderRadius.circular
          child: AppBar(
            centerTitle: true,
            title: Text(
              title[currentSelectedIndex],
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    Color.fromARGB(255, 90, 161, 75),
                    Color.fromARGB(255, 70, 227, 78),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: pages(currentSelectedIndex),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.circular(
          30,
        ), // FIXED: Use BorderRadius.circular
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 118, 222, 98),
          currentIndex: currentSelectedIndex,
          selectedItemColor: const Color.fromARGB(255, 1, 99, 4),
          unselectedItemColor: const Color.fromARGB(255, 131, 131, 131),
          onTap: (value) {
            setState(() {
              currentSelectedIndex = value;
            });
          },
          items: const [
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

  Widget pages(int currentSelectedIndex) {
    switch (currentSelectedIndex) {
      case 0:
        return const WorkerHomePage();
      case 1:
        return const WorkerRequestScreen();
      case 2:
        return const WorkerNotification();
      case 3:
        return const WorkerProfilePage();
      default:
        return const WorkerHomePage();
    }
  }
}
