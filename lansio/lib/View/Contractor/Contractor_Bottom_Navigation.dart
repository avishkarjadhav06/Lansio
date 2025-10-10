// // ignore_for_file: file_names

// import 'package:flutter/material.dart';
// import 'package:lansio/View/Contractor/Contractor_Message.dart';
// //import 'package:lansio/View/ChatPage.dart';
// import 'package:lansio/View/Contractor/Contractor_Profile.dart';
// import 'package:lansio/View/Contractor/Contractor_Request_Page.dart';
// import 'package:lansio/View/Contractor/Current_Contracts.dart';
// import 'package:lansio/View/Contractor/contractor_Notification.dart';
// //import 'package:lansio/View/ExplorePage.dart';
// //import 'package:lansio/View/HomePage.dart';
// import 'package:lansio/View/Menu_Drawer.dart';
// //import 'package:lansio/View/ProfilePage.dart';

// class ContractorBottomNavigation extends StatefulWidget {
//   const ContractorBottomNavigation({super.key});

//   @override
//   State<ContractorBottomNavigation> createState() =>
//       _ContractorBottomNavigationState();
// }

// class _ContractorBottomNavigationState
//     extends State<ContractorBottomNavigation> {
//   List<String> title = [
//     "Current Contracts",
//     "Client's Request",
//     "Notification",
//     "Profile",
//   ];

//     List<Widget>? getPageActions(int currentSelectedIndex) {
//     if (currentSelectedIndex == 0) {
//       // Home page: add notification icon
//       return [
//         IconButton(
//           icon: const Icon(Icons.notifications_none, color: Colors.black),
//           onPressed: () {
//             // Handle notification tap
//             Navigator.of(context).push(
//               MaterialPageRoute(
//                 builder: (context) {
//                   return ContractorNotification();
//                 },
//               ),
//             );
//           },
//         ),
//       ];
//     } else if (currentSelectedIndex == 3) {
//       // Profile page: settings menu
//       return [
//         IconButton(
//           icon: const Icon(Icons.settings_outlined, color: Colors.black),
//           onPressed: () => (

//           ),
//         ),
//       ];
//     }
//     return null; // no actions for other pages
//   }
//   int currentSelectedIndex = 0;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: MenuDrawer(),
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(40),
//         child: ClipRRect(
//           borderRadius: BorderRadiusGeometry.circular(20),
//           child: AppBar(
//             centerTitle: true,
//             title: Text(title[currentSelectedIndex],style: TextStyle(fontWeight: FontWeight.w600,color: Color.fromARGB(255, 255, 255, 255)),),
//              actions: getPageActions(currentSelectedIndex),
//             // 1. Set the background color to transparent
//             backgroundColor: Colors.transparent,
//             // 2. Remove the shadow (elevation)
//             elevation: 0,

//             // 3. Use the flexibleSpace property for the gradient
//             flexibleSpace: Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: <Color>[
//                     Color.fromARGB(255, 90, 161, 75), // A light green
//                     Color.fromARGB(255, 70, 227, 78), // A darker green
//                   ],
//                 ),
//               ),
//             ),

//           ),
//         ),
//       ),
//       body: pages(currentSelectedIndex),
//       bottomNavigationBar: ClipRRect(
//         // borderRadius: BorderRadiusGeometry.circular(30),
//         child: BottomNavigationBar(
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: Color.fromARGB(255, 118, 222, 98),
//           currentIndex: currentSelectedIndex,
//           selectedItemColor: const Color.fromARGB(255, 1, 99, 4),
//           unselectedItemColor: const Color.fromARGB(255, 131, 131, 131),
//           onTap: (value) {
//             currentSelectedIndex = value;
//             setState(() {});
//           },
//           items: [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home_outlined, size: 30),
//               label: "Home",
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.request_page_outlined, size: 30),
//               label: "Request",
//             ),

//             BottomNavigationBarItem(
//               icon: Icon(Icons.message_outlined, size: 30),
//               label: "Messages",
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.person_3_outlined, size: 30),
//               label: "Profile",
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   pages(int currentSelectedIndex) {
//     switch (currentSelectedIndex) {
//       case 0:
//         return CurrentContracts();

//       case 1:
//         return ClientRequestScreen();

//       case 2:
//         return MessagesPage();

//       case 3:
//         return ContractorProfileScreen();
//     }
//   }
// }
// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/Contractor/Contractor_Message.dart';
import 'package:lansio/View/Contractor/Contractor_Profile.dart';
import 'package:lansio/View/Contractor/Contractor_Request_Page.dart';
import 'package:lansio/View/Contractor/Current_Contracts.dart';
import 'package:lansio/View/Contractor/contractor_Notification.dart';
import 'package:lansio/View/Menu_Drawer.dart';
import 'package:lansio/View/SplashScreen.dart';

class ContractorBottomNavigation extends StatefulWidget {
  const ContractorBottomNavigation({super.key});

  @override
  State<ContractorBottomNavigation> createState() =>
      _ContractorBottomNavigationState();
}

class _ContractorBottomNavigationState
    extends State<ContractorBottomNavigation> {
  // Title list updated to reflect the 'Messages' tab
  List<String> title = [
    "Current Contracts",
    "Client's Request",
    "Messages",
    "Profile",
  ];

  // Function to show the Logout AlertDialog
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Profile Options"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                title: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.red, // Red text
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) {
                        return Splashscreen();
                      },
                    ),
                    (Route) => true,
                  );

                  print("User logged out!");
                },
              ),
              ListTile(
                title: const Text("Cancel"),
                onTap: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Function to dynamically determine App Bar actions
  List<Widget>? getPageActions(int currentSelectedIndex) {
    if (currentSelectedIndex == 0) {
      // Home page: add notification icon
      return [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black),
          onPressed: () {
            // Handle notification tap
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return ContractorNotification();
                },
              ),
            );
          },
        ),
      ];
    } else if (currentSelectedIndex == 3) {
      // Profile page: settings menu
      return [
        IconButton(
          icon: const Icon(Icons.settings_outlined, color: Colors.black),
          // CALLS THE NEW LOGOUT DIALOG FUNCTION
          onPressed: () => _showLogoutDialog(context),
        ),
      ];
    }
    return null; // no actions for other pages
  }

  int currentSelectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: AppBar(
            centerTitle: true,
            title: Text(
              title[currentSelectedIndex],
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            // Dynamically set actions based on the current tab
            actions: getPageActions(currentSelectedIndex),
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
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 118, 222, 98),
          currentIndex: currentSelectedIndex,
          selectedItemColor: const Color.fromARGB(255, 1, 99, 4),
          unselectedItemColor: const Color.fromARGB(255, 131, 131, 131),
          onTap: (value) {
            currentSelectedIndex = value;
            setState(() {});
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 30),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.request_page_outlined, size: 30),
              label: "Request",
            ),
            // Icon updated to message_outlined and label to Messages
            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined, size: 30),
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

  // Maps the current index to the corresponding widget
  pages(int currentSelectedIndex) {
    switch (currentSelectedIndex) {
      case 0:
        return CurrentContracts();

      case 1:
        return ClientRequestScreen();

      case 2:
        // Page updated from ContractorNotification to ContractorMessage
        return MessagesPage();

      case 3:
        return ContractorProfileScreen();
    }
  }
}
