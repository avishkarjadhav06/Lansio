// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lansio/Controller/LoginPageController.dart';
import 'package:lansio/View/BottomNavBar.dart';
import 'package:lansio/View/Contractor/Contractor_Bottom_Navigation.dart';
import 'package:lansio/View/LoginPage.dart';
import 'package:lansio/View/Worker/Worker_Bottom_Navigation.dart';
import 'package:lansio/View/onboardingPage.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    navigateToScreen();
  }

  void navigateToScreen() async {
    await Future.delayed(const Duration(seconds: 3));

    final firebaseUser = FirebaseAuth.instance.currentUser;
    Logincontroller logincontrollerobj = Logincontroller();
    await logincontrollerobj.getSharedPrefData();

    // Onboarding check
    if (!logincontrollerobj.isOnboardingSeen) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => OnboardingPage()),
      );
      return;
    }

    // If no Firebase user is logged in
    if (firebaseUser == null) {
      logincontrollerobj.clearSharedPref(); // Clear stale data
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => Loginpage()));
      return;
    }

    // Fetch the actual accountType from Firestore for logged-in Firebase user
    String? accountType;
    final uid = firebaseUser.uid;
    for (String col in ['users', 'contractors', 'workers']) {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection(col)
          .doc(uid)
          .get();
      if (userDoc.exists) {
        accountType = userDoc.get('accountType');
        break;
      }
    }

    if (accountType == null) {
      logincontrollerobj.clearSharedPref();
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => Loginpage()));
      return;
    }

    await logincontrollerobj.setSharedPrefData({
      'email': logincontrollerobj.email,
      'password': logincontrollerobj.password,
      'loginflag': true,
      'seenOnboarding': true,
      'accountType': accountType,
    });

    if (accountType == 'User Account') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const BottomNavBar()),
      );
    } else if (accountType == 'Contractor Account') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => ContractorBottomNavigation()),
      );
    } else if (accountType == 'Worker Account') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => WorkerBottomNavigation()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/logo.png", width: 120, height: 120),
            const SizedBox(height: 20),
            const Text(
              "Welcome to Lansio",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

