import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:lansio/View/Contractor/Edit_Contractor_Profile.dart';

// --- Profile Data Model ---
class ContractorProfile {
  final String name;
  final String phoneNo; // Note: This field will hold data['mobile'] from Firestore
  final double rating;
  final String bio;
  final List<String> postUrls;
  final String? profileImage;
  final String? email;
  final String? mobile; // Redundant but kept for model compatibility

  const ContractorProfile({
    required this.name,
    required this.phoneNo,
    required this.rating,
    required this.bio,
    required this.postUrls,
    this.profileImage,
    this.email,
    this.mobile,
  });

  // Factory constructor to create from Firestore data
  factory ContractorProfile.fromFirestore(Map<String, dynamic> data) {
    // We use the fields you provided in your database structure: name, mobile, email, etc.
    return ContractorProfile(
      name: data['name'] ?? 'Contractor Name Not Set', // Use dynamic data['name']
      phoneNo: data['mobile'] ?? 'Phone not set', // Use dynamic data['mobile'] for the primary phone display
      rating: (data['rating'] as num?)?.toDouble() ?? 4.5, // Handles int or double and provides fallback
      bio: data['bio'] ?? 'No bio available. Please edit your profile to add one.', // Use dynamic data['bio']
      postUrls: List<String>.from(data['postUrls'] ?? []), // Use dynamic data['postUrls']
      profileImage: data['profileImage'], // Use dynamic data['profileImage']
      email: data['email'], // Use dynamic data['email']
      mobile: data['mobile'], // Use dynamic data['mobile']
    );
  }

  // A helper method for creating an editable copy (used for forms)
  ContractorProfile copyWith({
    String? name,
    String? phoneNo,
    double? rating,
    String? bio,
    List<String>? postUrls,
    String? profileImage,
    String? email,
    String? mobile,
  }) {
    return ContractorProfile(
      name: name ?? this.name,
      phoneNo: phoneNo ?? this.phoneNo,
      rating: rating ?? this.rating,
      bio: bio ?? this.bio,
      postUrls: postUrls ?? this.postUrls,
      profileImage: profileImage ?? this.profileImage,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
    );
  }
}

// --- The Main Profile Screen Widget (Stateful to allow updates) ---
class ContractorProfileScreen extends StatefulWidget {
  const ContractorProfileScreen({super.key});

  @override
  State<ContractorProfileScreen> createState() =>
      _ContractorProfileScreenState();
}

class _ContractorProfileScreenState extends State<ContractorProfileScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Real-time stream for contractor data (Reads from 'contractors' collection)
  Stream<ContractorProfile?> get contractorDataStream {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return Stream.value(null);

    return _firestore.collection('contractors').doc(userId).snapshots().map((
      snapshot,
    ) {
      if (snapshot.exists && snapshot.data() != null) {
        return ContractorProfile.fromFirestore(snapshot.data()!);
      }
      return null;
    });
  }

  void _handleAddPost() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add Post functionality will be implemented')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userId = _auth.currentUser?.uid;

    if (userId == null) {
      return _buildLoginPrompt();
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 233, 234, 232),
      body: StreamBuilder<ContractorProfile?>(
        stream: contractorDataStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return _buildNoData();
          }

          final profileData = snapshot.data!;
          return _buildProfileWithData(profileData);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleAddPost,
        icon: const Icon(Icons.add_a_photo_outlined),
        label: const Text('Add Post'),
        backgroundColor: const Color.fromARGB(255, 90, 161, 75),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
    );
  }

  Widget _buildLoginPrompt() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.person_off, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          const Text("Please login to view contractor profile"),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // Add your login navigation here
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
          const Text("No contractor profile data found"),
        ],
      ),
    );
  }

  Widget _buildProfileWithData(ContractorProfile profileData) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          _buildProfileHeader(context, profileData),
          const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),
          _buildAboutUsSection(profileData),
          const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),
          _buildContactInfoSection(profileData),
          const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Projects & Media',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          if (profileData.postUrls.isNotEmpty) // Only show grid if there are posts
            _buildPostsGrid(context, profileData)
          else
            _buildNoPostsPlaceholder(), // Added placeholder for no posts
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, ContractorProfile profileData) {
    const double coverHeight = 180.0;
    const double profilePictureRadius = 50.0;
    const double stackHeight = coverHeight + profilePictureRadius;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: stackHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Cover Image - Using network image (Placeholder, as no cover field was in your data)
              Container(
                height: coverHeight,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  image: const DecorationImage(
                    image: NetworkImage("https://placehold.co/600x400/007AFF/ffffff?text=Contractor+Cover"),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.2),
                      ],
                    ),
                  ),
                ),
              ),

              // Profile Picture and Edit Button
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Profile Picture with white border/ring
                      Container(
                        padding: const EdgeInsets.all(4.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).scaffoldBackgroundColor,
                        ),
                        child: CircleAvatar(
                          radius: profilePictureRadius,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: _getProfileImage(profileData.profileImage),
                        ),
                      ),

                      // Edit Icon Button
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => EditContractorProfile(
                                  currentProfile: profileData,
                                  onProfileUpdated: (_) {
                                    setState(() {});
                                  },
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color.fromARGB(255, 90, 161, 75),
                              border: Border.all(
                                color: Theme.of(context).scaffoldBackgroundColor,
                                width: 3,
                              ),
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),
        Text(
          profileData.name, // Dynamic name
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.phone, size: 18, color: Colors.blueGrey.shade400),
            const SizedBox(width: 4),
            Text(
              profileData.phoneNo, // Dynamic phone (from data['mobile'])
              style: TextStyle(fontSize: 16, color: Colors.blueGrey.shade700),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
            const SizedBox(width: 4),
            Text(
              '${profileData.rating.toStringAsFixed(1)} Rating', // Dynamic rating
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  ImageProvider _getProfileImage(String? imageUrl) {
    if (imageUrl != null && imageUrl.isNotEmpty && imageUrl.startsWith('http')) {
      return NetworkImage(imageUrl);
    } else {
      // Fallback to a default network image or asset
      return const NetworkImage("https://placehold.co/100x100/007AFF/ffffff?text=Profile");
    }
  }

  Widget _buildAboutUsSection(ContractorProfile profileData) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About Us',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              profileData.bio, // Dynamic bio
              style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: Colors.blueGrey.shade800,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfoSection(ContractorProfile profileData) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Contact Information',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                if (profileData.email != null && profileData.email!.isNotEmpty)
                  _buildContactRow(Icons.email, 'Email', profileData.email!), // Dynamic email
                if (profileData.phoneNo.isNotEmpty)
                  _buildContactRow(Icons.phone, 'Phone', profileData.phoneNo), // Dynamic phone
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromARGB(255, 90, 161, 75), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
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
          ),
        ],
      ),
    );
  }

  Widget _buildPostsGrid(BuildContext context, ContractorProfile profileData) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 4.0,
          mainAxisSpacing: 4.0,
          childAspectRatio: 1.0,
        ),
        itemCount: profileData.postUrls.length, // Dynamic post count
        itemBuilder: (context, index) {
          final url = profileData.postUrls[index]; // Dynamic post URL
          return AspectRatio(
            aspectRatio: 1.0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade200,
                image: DecorationImage(
                  image: NetworkImage(url),
                  fit: BoxFit.cover,
                ),
              ),
              child: index % 2 == 1
                  ? const Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: EdgeInsets.all(4.0),
                        child: Icon(
                          Icons.videocam,
                          color: Colors.white,
                          size: 24,
                          shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                        ),
                      ),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }

  Widget _buildNoPostsPlaceholder() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32.0),
        child: Column(
          children: [
            Icon(Icons.photo_library_outlined, size: 40, color: Colors.grey),
            SizedBox(height: 8),
            Text(
              "No projects posted yet.",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            Text(
              "Tap 'Add Post' to showcase your work!",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}


// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';

// //import 'package:lansio/View/Cotractor/edit_Contractor_Profile.dart';
// import 'package:lansio/View/Contractor/Edit_Contractor_Profile.dart';

// // --- Profile Data Model ---
// class ContractorProfile {
//   final String name;
//   final String location;
//   final double rating;
//   final String bio;
//   final List<String> postUrls; // Placeholder for image/video paths

//   const ContractorProfile({
//     required this.name,
//     required this.location,
//     required this.rating,
//     required this.bio,
//     required this.postUrls,
//   });

//   // A helper method for creating an editable copy (used for forms)
//   ContractorProfile copyWith({
//     String? name,
//     String? location,
//     double? rating,
//     String? bio,
//     List<String>? postUrls,
//   }) {
//     return ContractorProfile(
//       name: name ?? this.name,
//       location: location ?? this.location,
//       rating: rating ?? this.rating,
//       bio: bio ?? this.bio,
//       postUrls: postUrls ?? this.postUrls,
//     );
//   }
// }

// // --- The Main Profile Screen Widget (Stateful to allow updates) ---
// class ContractorProfileScreen extends StatefulWidget {
//   const ContractorProfileScreen({super.key});

//   @override
//   State<ContractorProfileScreen> createState() =>
//       _ContractorProfileScreenState();
// }

// class _ContractorProfileScreenState extends State<ContractorProfileScreen> {
//   // Mutable state for the profile data
  
//   ContractorProfile _profileData = const ContractorProfile(
//     name: "Alex 'The Builder' Johnson",
//     location: "San Francisco, CA",
//     rating: 4.8,
//     bio:
//         "Dedicated master carpenter and general contractor with 15 years of experience in  Let's build something amazing together!",
//     postUrls: [
//       'https://placehold.co/600x400/007AFF/ffffff?text=Project+A',
//       'https://placehold.co/400x600/34C759/ffffff?text=Video+Tour',
//       'https://placehold.co/600x600/FF9500/ffffff?text=Finished+Work',
//       'https://placehold.co/600x400/FF3B30/ffffff?text=Design+Sketch',
//       'https://placehold.co/400x600/5856D6/ffffff?text=Before+%26+After',
//       'https://placehold.co/600x600/AF52DE/ffffff?text=Client+Review',
//     ],
//   );

//   void updateProfile(ContractorProfile updatedProfile) {
//     setState(() {
//       _profileData = updatedProfile;
//       // You would typically save this to a database here
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Profile updated successfully to: ${_profileData.name}',
//           ),
//         ),
//       );
//     });
//   }

  
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 233, 234, 232),

//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: <Widget>[
//             // --- Profile Picture and Info Header (with Cover) ---
//             _buildProfileHeader(context), // This widget now includes the cover

//             const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),

//             // --- About Us Section ---
//             _buildAboutUsSection(),

//             const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),

//             // --- Posts Section Label ---
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Recent Projects & Media',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),

//             // --- Posts Grid (Pictures and Videos) ---
//             _buildPostsGrid(context),
//             const SizedBox(height: 80), // Space for FAB
//           ],
//         ),
//       ),
//       // --- Floating Action Button for Add Post ---
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {
//           // TODO: Implement navigation to a new post creation screen
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Add New Post Pressed!')),
//           );
//         },
        
//         icon: const Icon(Icons.add_a_photo_outlined),
//         label: const Text('Add Post'),
//         backgroundColor: const Color.fromARGB(255, 90, 161, 75),
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
//     );
//   }

//   // Uses Stack for Cover and Profile Picture Overlap
//   Widget _buildProfileHeader(BuildContext context) {
//     // Defines the height of the cover image and the profile picture radius
//     const double coverHeight = 180.0;
//     const double profilePictureRadius = 50.0;

//     // The Stack height is set to cover height + profile picture radius.
//     const double stackHeight = coverHeight + profilePictureRadius;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(
//           height: stackHeight, // Height for the Stack (Cover + Overlap)
//           child: Stack(
//             clipBehavior: Clip
//                 .none, // Allows the picture to draw outside the cover's bounds
//             children: [
//               // 1. Cover Page (Background)
//               Container(
//                 height: coverHeight,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(20),
//                     bottomRight: Radius.circular(20),
//                   ),
//                   image: const DecorationImage(
//                     image: AssetImage("assets/coverimage.webp"),
//                     fit: BoxFit.cover,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.only(
//                       bottomLeft: Radius.circular(20),
//                       bottomRight: Radius.circular(20),
//                     ),
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.black.withOpacity(0.0),
//                         Colors.black.withOpacity(0.2),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),




//               // 2. Profile Picture and Edit Button (Positioned for overlap)
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: Stack(
//                     clipBehavior: Clip
//                         .none, // Allows edit icon to be precisely positioned
//                     children: [
//                       // Profile Picture with white border/ring
//                       Container(
//                         padding: const EdgeInsets.all(4.0),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Theme.of(context).scaffoldBackgroundColor,
//                         ),
//                         child: CircleAvatar(
//                           radius: profilePictureRadius,
//                           backgroundColor: Colors.grey.shade200,
//                           backgroundImage: const AssetImage(
//                             "assets/Aadesh.jpg",
//                           ),
//                         ),
//                       ),

//                       // Edit Icon Button
//                       Positioned(
//                         right: 0,
//                         bottom: 0,
//                         child: GestureDetector(
//                           onTap: () {
//                             // TODO: Implement image selection logic
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text('Edit Profile Picture Pressed!'),
//                               ),
//                             );
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(4),
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color:Color.fromARGB(255, 90, 161, 75),
//                               border: Border.all(
//                                 color: Theme.of(
//                                   context,
//                                 ).scaffoldBackgroundColor,
//                                 width:
//                                     3, // Matches the profile picture border width
//                               ),
//                             ),
//                             child: GestureDetector(
//                               onTap: () {
//                                 Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder: (context) {
//                                       return EditContractorProfile();
//                                     },
//                                   ),
//                                 );
//                               },
//                               child: const Icon(
//                                 Icons.edit,
//                                 color: Colors.white,
//                                 size: 18,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),

//         // --- Name, Location, Rating ---
//         const SizedBox(height: 16),

//         // Name
//         Text(
//           _profileData.name,
//           style: const TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.w800,
//             color: Color(0xFF333333),
//           ),
//         ),
//         const SizedBox(height: 8),

//         // Location and Rating Star (alongside/below)
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Location
//             Icon(Icons.location_on, size: 18, color: Colors.blueGrey.shade400),
//             const SizedBox(width: 4),
//             Text(
//               _profileData.location,
//               style: TextStyle(fontSize: 16, color: Colors.blueGrey.shade700),
//             ),
//             const SizedBox(width: 16),

//             // Rating Star
//             const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
//             const SizedBox(width: 4),
//             Text(
//               '${_profileData.rating} Rating',
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF333333),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 24), // Final space before the divider
//       ],
//     );
//   }

//   Widget _buildAboutUsSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'About Us ',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.blueGrey.shade50,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               _profileData.bio, // Use _profileData
//               style: TextStyle(
//                 fontSize: 16,
//                 height: 1.4,
//                 color: Colors.blueGrey.shade800,
//               ),
//               textAlign: TextAlign.justify,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPostsGrid(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: GridView.builder(
//         // IMPORTANT: Must be true when GridView is inside SingleChildScrollView
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 3, // 3 items per row
//           crossAxisSpacing: 4.0,
//           mainAxisSpacing: 4.0,
//           childAspectRatio: 1.0,
//         ),
//         itemCount: _profileData.postUrls.length, // Use _profileData
//         itemBuilder: (context, index) {
//           final url = _profileData.postUrls[index];
//           // Use an AspectRatio to ensure items are square
//           return AspectRatio(
//             aspectRatio: 1.0,
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 color: Colors.grey.shade200,
//                 image: DecorationImage(
//                   image: NetworkImage(url),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               // Optional: Display a video icon in the corner
//               child:
//                   index % 2 ==
//                       1 // Simple logic to show some are 'videos'
//                       ? const Align(
//                           alignment: Alignment.bottomRight,
//                           child: Padding(
//                             padding: EdgeInsets.all(4.0),
//                             child: Icon(
//                               Icons.videocam,
//                               color: Colors.white,
//                               size: 24,
//                               shadows: [Shadow(color: Colors.black, blurRadius: 4)],
//                             ),
//                           ),
//                         )
//                       : null,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }