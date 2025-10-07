import 'package:flutter/material.dart';
import 'package:lansio/View/edit_Contractor_Profile.dart';
// --- Main Application Setup ---
// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Contractor Profile',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blueGrey,
//         useMaterial3: true,
//         fontFamily: 'Inter',
//       ),
//       home:  ContractorProfileScreen(),
//     );
//   }
// }

// --- Profile Data Model (Placeholder) ---
class ContractorProfile {
  final String name;
  final String location;
  final double rating;
  final String bio;
  final List<String> postUrls; // Placeholder for image/video paths

  ContractorProfile({
    required this.name,
    required this.location,
    required this.rating,
    required this.bio,
    required this.postUrls,
  });
}

// --- The Main Profile Screen Widget ---
class ContractorProfileScreen extends StatelessWidget {
  ContractorProfileScreen({super.key});

  // Placeholder data for the contractor
  final ContractorProfile profileData = ContractorProfile(
    name: "Alex 'The Builder' Johnson",
    location: "San Francisco, CA",
    rating: 4.8,
    bio:
        "Dedicated master carpenter and general contractor with 15 years of experience in residential remodels and custom furniture. My focus is on quality craftsmanship and transparent communication. Let's build something amazing together!",
    postUrls: [
      'https://placehold.co/600x400/007AFF/ffffff?text=Project+A',
      'https://placehold.co/400x600/34C759/ffffff?text=Video+Tour',
      'https://placehold.co/600x600/FF9500/ffffff?text=Finished+Work',
      'https://placehold.co/600x400/FF3B30/ffffff?text=Design+Sketch',
      'https://placehold.co/400x600/5856D6/ffffff?text=Before+%26+After',
      'https://placehold.co/600x600/AF52DE/ffffff?text=Client+Review',
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Contractor Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          // Corner Edit Option
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.blueGrey),
            onPressed: () {
              // TODO: Implement navigation to an edit profile screen
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return EditContractorProfile();
                  },
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // --- Profile Picture and Info Header ---
            _buildProfileHeader(context),

            const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),

            // --- About Us Section ---
            _buildAboutUsSection(),

            const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),

            // --- Posts Section Label ---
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

            // --- Posts Grid (Pictures and Videos) ---
            _buildPostsGrid(context),
            const SizedBox(height: 80), // Space for FAB
          ],
        ),
      ),
      // --- Floating Action Button for Add Post ---
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Implement navigation to a new post creation screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add New Post Pressed!')),
          );
        },
        icon: const Icon(Icons.add_a_photo_outlined),
        label: const Text('Add Post'),
        backgroundColor: const Color(0xFF1E88E5), // A nice blue shade
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // Profile Picture in the middle
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: const NetworkImage(
              'https://placehold.co/200x200/424242/ffffff?text=C',
            ),
          ),
          const SizedBox(height: 16),

          // Name
          Text(
            profileData.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 8),

          // Location and Rating Star (alongside/below)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Location
              Icon(
                Icons.location_on,
                size: 18,
                color: Colors.blueGrey.shade400,
              ),
              const SizedBox(width: 4),
              Text(
                profileData.location,
                style: TextStyle(fontSize: 16, color: Colors.blueGrey.shade700),
              ),
              const SizedBox(width: 16),

              // Rating Star
              const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
              const SizedBox(width: 4),
              Text(
                '${profileData.rating} Rating',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutUsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About Us (The Contractor)',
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
              profileData.bio,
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

  Widget _buildPostsGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        // IMPORTANT: Must be true when GridView is inside SingleChildScrollView
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 items per row
          crossAxisSpacing: 4.0,
          mainAxisSpacing: 4.0,
          childAspectRatio: 1.0,
        ),
        itemCount: profileData.postUrls.length,
        itemBuilder: (context, index) {
          final url = profileData.postUrls[index];
          // Use an AspectRatio to ensure items are square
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
              // Optional: Display a video icon in the corner
              child:
                  index % 2 ==
                      1 // Simple logic to show some are 'videos'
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
}
