// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/User/HomePage.dart';
import 'package:lansio/View/Menu_Drawer.dart';
import 'package:lansio/View/User/User_Chat_Page.dart';
import 'package:lansio/View/User/User_Explore_Page.dart';
import 'package:lansio/View/User/User_Profile_Page.dart';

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
        child: AppBar(
          backgroundColor: const Color.fromARGB(255, 185, 250, 187),
          elevation: 0,
          centerTitle: true,
          title: Text(
            getPageTitle(currentSelectedIndex),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),

      body: pages(currentSelectedIndex),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 185, 250, 187),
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
        return UserExplorePage();

      case 2:
        return UserChatPage();

      case 3:
        return UserProfilePage();

      default:
        return Container();
    }
  }

  getPageTitle(int index) {
    switch (index) {
      case 0:
        return "LandConnect";
      case 1:
        return "Explore";
      case 2:
        return "Messages";
      case 3:
        return "Profile";
      default:
        return "";
    }
  }
}
