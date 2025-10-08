// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/Controller/LoginPageController.dart';
import 'package:lansio/View/BottomNavBar.dart';
import 'package:lansio/View/LoginPage.dart';
import 'package:lansio/View/onboardingPage.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

void navigateToScreen(BuildContext context) async {
  await Future.delayed(Duration(seconds: 3), () async {
    Logincontroller logincontrollerobj = Logincontroller();
    await logincontrollerobj.getSharedPrefData();

    if (!logincontrollerobj.isOnboardingSeen) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return OnboardingPage();
          },
        ),
      );
    }else if (logincontrollerobj.isLoggedIn) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return BottomNavBar();
          },
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return Loginpage();
          },
        ),
      );
    }
  });
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    navigateToScreen(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          //children: [Image.asset("")],
        ),
      ),
    );
  }
}
