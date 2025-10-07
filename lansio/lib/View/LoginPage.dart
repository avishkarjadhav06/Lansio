// // ignore_for_file: file_names

// import 'dart:developer';

// // import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:lansio/Controller/LoginPageController.dart';
// import 'package:lansio/View/BottomNavBar.dart';
// import 'package:lansio/View/SignUPPage.dart';
// import 'package:lansio/View/SnackbarScreen.dart';

// class Loginpage extends StatefulWidget {
//   const Loginpage({super.key});

//   @override
//   State<Loginpage> createState() => _LoginscreenState();
// }

// class _LoginscreenState extends State<Loginpage> {
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passController = TextEditingController();

//   final FirebaseAuth _firebaseAuthobj = FirebaseAuth.instance;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(10.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "Sign In",
//                 style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 20),
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Username",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                 ],
//               ),
//               TextField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   hintText: "Enter EmailId",
//                 ),
//               ),

//               SizedBox(height: 20),
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Password",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                 ],
//               ),
//               TextField(
//                 controller: passController,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   hintText: "Enter Password", 
//                 ),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 style: ButtonStyle(
//                   backgroundColor: WidgetStatePropertyAll(Colors.blue),
//                 ),
//                 onPressed: () async {
//                   if (emailController.text.trim().isNotEmpty &&
//                       passController.text.trim().isNotEmpty) {
//                     try {
//                       UserCredential userCredentialobj = await _firebaseAuthobj
//                           .signInWithEmailAndPassword(
//                             email: emailController.text,
//                             password: passController.text,
//                           );
//                       log("UserCredential:$userCredentialobj");

//                       Map<String, dynamic> data = {
//                         'email': emailController.text,
//                         'password': passController.text,
//                         'loginflag': true,
//                       };
//                       Logincontroller().setSharedPrefData(data);

//                       Snackbarscreen().showCustomSnackBar(
//                         context,
//                         "Login SuccessFully",
//                         bgColor: Colors.green,
//                       );
//                       emailController.clear();
//                       passController.clear();

//                       Navigator.of(context).pushReplacement(
//                         MaterialPageRoute(
//                           builder: (context) {
//                             return BottomNavBar();
//                           },
//                         ),
//                       );
//                     } on FirebaseAuthException catch (error) {
//                       Snackbarscreen().showCustomSnackBar(
//                         context,
//                         error.message!,
//                         bgColor: Colors.red,
//                       );
//                     }
//                   } else {
//                     Snackbarscreen().showCustomSnackBar(
//                       context,
//                       "Enter Valid Details",
//                       bgColor: Colors.red,
//                     );
//                   }
//                 },
//                 child: Text(
//                   "Submit",
//                   style: TextStyle(
//                     fontSize: 30,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20),
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(
//                       builder: (context) {
//                         return SignUPPage();
//                       },
//                     ),
//                   );
//                 },
//                 child: Text(
//                   "Don't have account? SignUp",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5F8F4), Color(0xFF8CC34A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 34.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Lansio",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF34734D),
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  "Connect. Build. Grow",
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 34),

                // Username
                _buildInputField(
                  controller: emailController,
                  label: "Username",
                  hint: "Username",
                  icon: Icons.person,
                  isPassword: false,
                ),
                const SizedBox(height: 14),

                // Password
                _buildInputField(
                  controller: passController,
                  label: "Password",
                  hint: "Password",
                  icon: Icons.lock,
                  isPassword: true,
                  suffix: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF52B463),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () async {
                      if (emailController.text.trim().isNotEmpty &&
                          passController.text.trim().isNotEmpty) {
                        try {
                          UserCredential userCredentialobj =
                              await _firebaseAuthobj.signInWithEmailAndPassword(
                            email: emailController.text,
                            password: passController.text,
                          );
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
                              builder: (context) => BottomNavBar(),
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
                    child: const Text(
                      "Login",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Divider for "or continue with"
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey[350], thickness: 1)),
                    const SizedBox(width: 8),
                    const Text("or continue with", style: TextStyle(color: Colors.black87)),
                    const SizedBox(width: 8),
                    Expanded(child: Divider(color: Colors.grey[350], thickness: 1)),
                  ],
                ),
                const SizedBox(height: 16),

                // Alternate method
                Material(
                  color: Colors.white,
                  elevation: 0,
                  borderRadius: BorderRadius.circular(22),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 9, horizontal: 20),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.email, color: Colors.purpleAccent, size: 23),
                          const SizedBox(width: 8),
                          const Text(
                            "Continue with Email/Password",
                            style: TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.w500,
                                fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // "Don't have an account" link
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => SignUPPage()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 15,
                          fontWeight: FontWeight.w400),
                      children: [
                        TextSpan(
                          text: "Sign Up",
                          style: TextStyle(
                            color: Colors.green[700],
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required bool isPassword,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF34734D),
              )),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF7F8FA),
            hintText: hint,
            prefixIcon: Icon(icon, color: Color(0xFF52B463)),
            suffixIcon: suffix,
            contentPadding: const EdgeInsets.symmetric(
                vertical: 18, horizontal: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: BorderSide.none,
            ),
          ),
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
