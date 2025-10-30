// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/Controller/LoginPageController.dart';
import 'package:lansio/View/LoginPage.dart';
import 'package:lansio/View/SnackbarScreen.dart';
import 'package:lansio/View/User/User_Notification_page.dart';
import 'package:lansio/View/Worker/Worker_HomePage.dart';
import 'package:lansio/View/Worker/Worker_Notification.dart';
import 'package:lansio/View/Worker/Worker_ProfilePage.dart';
import 'package:lansio/View/Worker/Worker_RequestPage.dart';

class WorkerBottomNavigation extends StatefulWidget {
  const WorkerBottomNavigation({super.key});

  @override
  State<WorkerBottomNavigation> createState() => _WorkerBottomNavigationState();
}

class _WorkerBottomNavigationState extends State<WorkerBottomNavigation> {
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
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(0),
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
            actions: getPageActions(currentSelectedIndex), // Added actions here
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
        borderRadius: BorderRadius.circular(30),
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

  // Corrected method to return List<Widget> instead of List<Widget>?
  List<Widget> getPageActions(int index) {
    if (index == 0) {
      // Home page: add notification icon
      return [
        IconButton(
          icon: const Icon(
            Icons.notifications_none,
            color: Colors.white,
          ), // Changed to white for visibility
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const UserNotificationsPage(),
              ),
            );
          },
        ),
      ];
    } else if (index == 3) {
      // Profile page: settings menu
      return [
        IconButton(
          icon: const Icon(
            Icons.settings_outlined,
            color: Colors.white,
          ), // Changed to white for visibility
          onPressed: _showSettingsMenu,
        ),
      ];
    }
    return []; // Return empty list instead of null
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
                  // Already on profile page, no need to navigate again
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Navigate to detailed settings page"),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pop(context); // Close the bottom sheet first
                  _performLogout();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _performLogout() {
    Logincontroller().clearSharedPref();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Loginpage()),
      (route) => false,
    );
    Snackbarscreen().showCustomSnackBar(
      context,
      "Log Out Successful",
      bgColor: Colors.green,
    );
  }
}
