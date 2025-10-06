// ignore_for_file: file_names

import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lansio/View/LoginPage.dart';
import 'package:lansio/View/SnackbarScreen.dart';

class SignUPPage extends StatefulWidget {
  const SignUPPage({super.key});

  @override
  State<SignUPPage> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<SignUPPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  final FirebaseAuth _firebaseauthobj = FirebaseAuth.instance;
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
                "Sign UP",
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
                  hint: Text("Enter EmailId"),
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
                  hint: Text("Enter Password"),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                ),
                onPressed: () async {
                  if (emailController.text.trim().isNotEmpty &&
                      passController.text.isNotEmpty) {
                    try {
                      UserCredential userCredentialobj = await _firebaseauthobj
                          .createUserWithEmailAndPassword(
                            email: emailController.text,
                            password: passController.text,
                          );
                      log("userCredential $userCredentialobj");

                      Snackbarscreen().showCustomSnackBar(
                        context,
                        "Account Created Successfully",
                        bgColor: Colors.green,
                      );
                      emailController.clear();
                      passController.clear();

                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return Loginpage();
                          },
                        ),
                      );
                    } on FirebaseAuthException catch (error) {
                      log("error code :${error.code}");
                      log("error message :${error.message}");

                      if (error.code.toString() == "invalid-email") {
                        Snackbarscreen().showCustomSnackBar(
                          context,
                          "Enter valid email id",
                          bgColor: Colors.red,
                        );
                      } else {
                        Snackbarscreen().showCustomSnackBar(
                          context,
                          error.message!,
                          bgColor: Colors.red,
                        );
                      }
                    }
                  } else {
                    Snackbarscreen().showCustomSnackBar(
                      context,
                      "Enter Valid Data",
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
                        return Loginpage();
                      },
                    ),
                  );
                },
                child: Text(
                  "Already have an Account? SignIN",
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
