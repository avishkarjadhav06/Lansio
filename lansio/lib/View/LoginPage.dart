// ignore_for_file: file_names

import 'dart:developer';

// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lansio/Controller/LoginPageController.dart';
import 'package:lansio/View/BottomNavBar.dart';
import 'package:lansio/View/SignUPPage.dart';
import 'package:lansio/View/SnackbarScreen.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginpage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  final FirebaseAuth _firebaseAuthobj = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sign In",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Username",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Enter EmailId",
                ),
              ),

              SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Password",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              TextField(
                controller: passController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Enter Password", 
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                ),
                onPressed: () async {
                  if (emailController.text.trim().isNotEmpty &&
                      passController.text.trim().isNotEmpty) {
                    try {
                      UserCredential userCredentialobj = await _firebaseAuthobj
                          .signInWithEmailAndPassword(
                            email: emailController.text,
                            password: passController.text,
                          );
                      log("UserCredential:$userCredentialobj");

                      Map<String, dynamic> data = {
                        'email': emailController.text,
                        'password': passController.text,
                        'loginflag': true,
                      };
                      Logincontroller().setSharedPrefData(data);

                      Snackbarscreen().showCustomSnackBar(
                        context,
                        "Login SuccessFully",
                        bgColor: Colors.green,
                      );
                      emailController.clear();
                      passController.clear();

                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) {
                            return BottomNavBar();
                          },
                        ),
                      );
                    } on FirebaseAuthException catch (error) {
                      Snackbarscreen().showCustomSnackBar(
                        context,
                        error.message!,
                        bgColor: Colors.red,
                      );
                    }
                  } else {
                    Snackbarscreen().showCustomSnackBar(
                      context,
                      "Enter Valid Details",
                      bgColor: Colors.red,
                    );
                  }
                },
                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return SignUPPage();
                      },
                    ),
                  );
                },
                child: Text(
                  "Don't have account? SignUp",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
