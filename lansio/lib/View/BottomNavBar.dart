// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/LoginPage.dart';
import 'package:lansio/View/SnackbarScreen.dart';
import 'package:lansio/View/User/ExplorePage.dart';
import 'package:lansio/View/User/User_Chat_Page.dart';
import 'package:lansio/View/User/User_Notification_page.dart';
import 'package:lansio/View/User/User_ProfilePage.dart';
import 'package:lansio/View/User/user_Homepage.dart';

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
      backgroundColor: const Color(0xFFECF2EC),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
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
          actions: getPageActions(currentSelectedIndex),
        ),
      ),
      body: pages(currentSelectedIndex),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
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

  // Return the page widget for each tab
  Widget pages(int index) {
    switch (index) {
      case 0:
        return const Homepage();
      case 1:
        return const Explorepage();
      case 2:
        return const UserChatPage();
      case 3:
        return const UserProfilepage();
      default:
        return Container();
    }
  }

  // Return the title for each page
  String getPageTitle(int index) {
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

  // Return AppBar actions depending on page
  List<Widget>? getPageActions(int index) {
    if (index == 0) {
      // Home page: add notification icon
      return [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black),
          onPressed: () {
            // Handle notification tap
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return UserNotificationPage();
                },
              ),
            );
          },
        ),
      ];
    } else if (index == 3) {
      // Profile page: settings menu
      return [
        IconButton(
          icon: const Icon(Icons.settings_outlined, color: Colors.black),
          onPressed: () => _showSettingsMenu(),
        ),
      ];
    }
    return null; // no actions for other pages
  }

  // Settings menu for Profile page
  void _showSettingsMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.blueGrey),
                title: const Text("Account Settings"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const UserProfilepage(),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) {
                        return Loginpage();
                      },
                    ),
                    (route) => false,
                  );
                  Snackbarscreen().showCustomSnackBar(
                    context,
                    "Log Out Successful",
                    bgColor: Colors.green,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
