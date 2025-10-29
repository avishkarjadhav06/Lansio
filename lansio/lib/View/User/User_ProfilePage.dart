import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lansio/View/LoginPage.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Real-time stream that checks all collections
  Stream<Map<String, dynamic>?> get userDataStream {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return Stream.value(null);

    return _firestore.collection('users').doc(userId).snapshots().map((
      snapshot,
    ) {
      if (snapshot.exists) {
        return snapshot.data();
      }
      return null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final userId = _auth.currentUser?.uid;

    if (userId == null) {
      return _buildLoginPrompt();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      body: StreamBuilder<Map<String, dynamic>?>(
        stream: userDataStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return _buildNoData();
          }

          final userData = snapshot.data!;
          return _buildProfile(userData);
        },
      ),
    );
  }

  Widget _buildLoginPrompt() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.person_off, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          const Text("Please login to view profile"),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Loginpage()),
                (route) => false,
              );
            },
            child: const Text("Login"),
          ),
        ],
      ),
    );
  }

  Widget _buildNoData() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          const Text("No profile data found"),
        ],
      ),
    );
  }

  Widget _buildProfile(Map<String, dynamic> userData) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Profile Header
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              height: 160,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/coverimage.jpg"), // CORRECT
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    //bottom: -50,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: CircleAvatar(
                        radius: 80,
                        backgroundColor: const Color.fromARGB(
                          255,
                          243,
                          242,
                          242,
                        ),
                        child: CircleAvatar(
                          radius: 75,
                          backgroundImage: _getImage(userData['profileImage']),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // User Info
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      userData['name'] ?? 'No Name',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      userData['accountType'] ?? 'User Account',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),

                    _buildDetailRow(
                      Icons.email,
                      'Email',
                      userData['email'] ?? 'Not set',
                    ),
                    _buildDetailRow(
                      Icons.phone,
                      'Mobile',
                      userData['mobile'] ?? 'Not set',
                    ),
                    _buildDetailRow(
                      Icons.location_on,
                      'Address',
                      userData['address'] ?? 'Not set',
                    ),
                    _buildDetailRow(
                      Icons.cake,
                      'Date of Birth',
                      _formatDate(userData['dob']),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  ImageProvider _getImage(String? profileImage) {
    if (profileImage != null &&
        profileImage.isNotEmpty &&
        profileImage.startsWith('http')) {
      return NetworkImage(profileImage);
    } else {
      return const AssetImage("assets/userprofile.jpeg");
    }
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromARGB(255, 173, 138, 138)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic date) {
    if (date == null) return 'Not set';
    if (date is Timestamp) {
      return "${date.toDate().day}/${date.toDate().month}/${date.toDate().year}";
    }
    if (date is String) return date;
    return 'Not set';
  }
}
