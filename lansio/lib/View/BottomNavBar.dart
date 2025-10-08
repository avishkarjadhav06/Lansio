// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/User/ChatPage.dart';
import 'package:lansio/View/User/ExplorePage.dart';
import 'package:lansio/View/User/HomePage.dart';
import 'package:lansio/View/Menu_Drawer.dart';
import 'package:lansio/View/User/User_ProfilePage.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottommNavigationBarState();
}

class _BottommNavigationBarState extends State<BottomNavBar> {
  int currentSelectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuDrawer(),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AppBar(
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
                    Color.fromARGB(255, 178, 202, 118), // A light green
                     Color.fromARGB(255, 70, 124, 70),
                      // A darker green
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: pages(currentSelectedIndex),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.green.shade200,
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
              icon: Icon(Icons.search_outlined, size: 30),
              label: "Explore",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.messenger_outline_sharp, size: 30),
              label: "Messages",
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
        return Homepage();

      case 1:
        return Explorepage();

      case 2:
        return ChatPage();

      case 3:
        return UserProfilepage();

      default:
        return Container();
    }
  }
}
