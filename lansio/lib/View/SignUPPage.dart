import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lansio/View/LoginPage.dart';
import 'package:lansio/View/SnackbarScreen.dart';

class SignUPPage extends StatefulWidget {
  const SignUPPage({super.key});

  @override
  State<SignUPPage> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<SignUPPage> with SingleTickerProviderStateMixin {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController passController = TextEditingController();

  // Profile pic
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  // DOB
  DateTime? selectedDate;

  // Animation variables
  bool _animateProfile = false;
  bool _animateFields = false;
  bool _animateButtons = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() => _animateProfile = true);
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() => _animateFields = true);
    });
    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() => _animateButtons = true);
    });
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _profileImage = File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/signupbackground.png"), // provide actual path here
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 800),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 30 * (1 - value)),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        children: const [
                          Text(
                            "Lansio",
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  offset: Offset(0, 0),
                                  blurRadius: 5,
                                  color: Colors.black45,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Connect. Build. Grow",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.white70),
                          ),
                          SizedBox(height: 34),
                        ],
                      ),
                    ),
                    AnimatedSlide(
                      duration: const Duration(milliseconds: 800),
                      offset: _animateFields ? Offset.zero : const Offset(0, 0.5),
                      curve: Curves.easeOut,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 800),
                        opacity: _animateFields ? 1 : 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
                          decoration: BoxDecoration(
                            // updated transparent box color for better clarity
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 14,
                                offset: const Offset(0, 13),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AnimatedScale(
                                scale: _animateProfile ? 1 : 0,
                                duration: const Duration(milliseconds: 700),
                                curve: Curves.elasticOut,
                                child: GestureDetector(
                                  onTap: _pickImage,
                                  child: CircleAvatar(
                                    radius: 42,
                                    backgroundColor: Colors.green.shade50,
                                    backgroundImage: _profileImage != null
                                        ? FileImage(_profileImage!)
                                        : null,
                                    child: _profileImage == null
                                        ? const Icon(Icons.camera_alt,
                                            size: 34, color: Colors.grey)
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 28),
                              _buildRoundedTextField(
                                controller: nameController,
                                hint: 'Username',
                                icon: Icons.person,
                              ),
                              const SizedBox(height: 16),
                              _buildRoundedTextField(
                                controller: emailController,
                                hint: 'Email',
                                icon: Icons.email,
                              ),
                              const SizedBox(height: 16),
                              _buildRoundedTextField(
                                controller: passController,
                                hint: 'Password',
                                obscure: true,
                                icon: Icons.lock,
                              ),
                              const SizedBox(height: 16),
                              _buildRoundedTextField(
                                controller: mobileController,
                                hint: 'Mobile',
                                icon: Icons.phone,
                                keyboardType: TextInputType.phone,
                              ),
                              const SizedBox(height: 16),
                              _buildRoundedTextField(
                                controller: addressController,
                                hint: 'Address',
                                icon: Icons.home,
                              ),
                              const SizedBox(height: 16),
                              GestureDetector(
                                onTap: () async {
                                  DateTime? date = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime(2000),
                                    firstDate: DateTime(1960),
                                    lastDate: DateTime.now(),
                                  );
                                  if (date != null) {
                                    setState(() => selectedDate = date);
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 18),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade400),
                                    borderRadius: BorderRadius.circular(24),
                                    color: Colors.grey.shade100,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        selectedDate == null
                                            ? "Select Date of Birth"
                                            : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey.shade800),
                                      ),
                                      const Icon(Icons.calendar_today, color: Colors.green),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedSlide(
                      duration: const Duration(milliseconds: 600),
                      offset: _animateButtons ? Offset.zero : const Offset(0, 0.3),
                      curve: Curves.easeOut,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 600),
                        opacity: _animateButtons ? 1 : 0,
                        child: SizedBox(
                          width: 230,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade700,
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              elevation: 0,
                            ),
                            onPressed: () async {
                              if (emailController.text.isNotEmpty &&
                                  passController.text.isNotEmpty &&
                                  nameController.text.isNotEmpty) {
                                try {
                                  await _firebaseAuth.createUserWithEmailAndPassword(
                                    email: emailController.text,
                                    password: passController.text,
                                  );
                                  Snackbarscreen().showCustomSnackBar(
                                    context,
                                    "Profile Created Successfully 🎉",
                                    bgColor: Colors.green,
                                  );
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Loginpage()));
                                } on FirebaseAuthException catch (error) {
                                  Snackbarscreen().showCustomSnackBar(
                                    context,
                                    error.message ?? "Signup failed",
                                    bgColor: Colors.red,
                                  );
                                }
                              } else {
                                Snackbarscreen().showCustomSnackBar(
                                  context,
                                  "Please fill all required fields",
                                  bgColor: Colors.red,
                                );
                              }
                            },
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSocialButton(
                      icon: Icons.email,
                      label: "Continue with Email/Password",
                      color: Colors.purple,
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildSocialButton(
                      icon: Icons.g_mobiledata,
                      label: "Continue with Google",
                      color: Colors.red,
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildSocialButton(
                      icon: Icons.facebook,
                      label: "Continue with Facebook",
                      color: Colors.blue,
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildSocialButton(
                      icon: Icons.phone_android,
                      label: "Continue with Mobile OTP",
                      color: Colors.green,
                      onTap: () {},
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? ",
                            style: TextStyle(color: Colors.white)),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => Loginpage()));
                          },
                          child: const Text(
                            "Sign In",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoundedTextField({
    required TextEditingController controller,
    required String hint,
    IconData? icon,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        prefixIcon: icon != null
            ? Icon(icon, color: const Color.fromARGB(255, 62, 160, 62))
            : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 17, horizontal: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(fontSize: 17),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(23),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        side: const BorderSide(color: Colors.black45),
      ),
      icon: Icon(icon, color: color),
      label: Text(
        label,
        style: const TextStyle(color: Colors.black87),
      ),
      onPressed: onTap,
    );
  }
}

