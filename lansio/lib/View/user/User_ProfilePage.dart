import 'package:flutter/material.dart';
import 'package:lansio/View/Contractor/Edit_Contractor_Profile.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContractorProfile {
  final String name;
  final String location;
  final String bio;
  final String mobileNumber;
  final String email;
  final String experience;
  final String skills;
  final String linkedinUrl;
  final String instagramUrl;

  const ContractorProfile({
    required this.name,
    required this.location,
    required this.bio,
    required this.mobileNumber,
    required this.email,
    required this.experience,
    required this.skills,
    required this.linkedinUrl,
    required this.instagramUrl,
  });

  ContractorProfile copyWith({
    String? name,
    String? location,
    String? bio,
    String? mobileNumber,
    String? email,
    String? experience,
    String? skills,
    String? linkedinUrl,
    String? instagramUrl,
  }) {
    return ContractorProfile(
      name: name ?? this.name,
      location: location ?? this.location,
      bio: bio ?? this.bio,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      experience: experience ?? this.experience,
      skills: skills ?? this.skills,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      instagramUrl: instagramUrl ?? this.instagramUrl,
    );
  }
}

class UserProfilepage extends StatefulWidget {
  const UserProfilepage({super.key});

  @override
  State<UserProfilepage> createState() => _UserProfilepageState();
}

class _UserProfilepageState extends State<UserProfilepage> {
  ContractorProfile _profileData = const ContractorProfile(
    name: "Virat Jadhav",
    location: "Ambegaon, Pune",
    bio:
        "Dedicated master carpenter and general contractor with 15 years of experience in residential remodels and custom furniture. Focused on quality craftsmanship and transparent communication.",
    mobileNumber: "+91 9876543210",
    email: "virat.jadhav@example.com",
    experience: "20 years",
    skills: "Builder",
    linkedinUrl: "https://www.linkedin.com/in/virat-jadhav",
    instagramUrl: "https://www.instagram.com/virat_jadhav",
  );

  void _updateProfile(ContractorProfile updatedProfile) {
    setState(() {
      _profileData = updatedProfile;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Profile updated successfully!'),
        ),
      );
    });
  }

  void _showSettingsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.blueGrey),
                title: const Text("Account Settings"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const EditContractorProfile(),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Logged out successfully.")),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'Contractor Profile',
          style: TextStyle(
              color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.blueGrey),
            onPressed: () => _showSettingsMenu(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 10),
            _buildInfoCard(),
            const Divider(height: 30, thickness: 1, indent: 20, endIndent: 20),
            _buildAboutUsSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    const double coverHeight = 180.0;
    const double profilePictureRadius = 55.0;
    const double stackHeight = coverHeight + profilePictureRadius;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: coverHeight,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            image: DecorationImage(
              image: AssetImage("assets/coverimage.webp"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -profilePictureRadius,
          left: 0,
          right: 0,
          child: CircleAvatar(
            radius: profilePictureRadius,
            backgroundColor: Colors.white,
            child: const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/userprofile.jpeg"),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 70, 16, 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              _profileData.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, color: Colors.grey, size: 18),
                const SizedBox(width: 4),
                Text(
                  _profileData.location,
                  style: const TextStyle(fontSize: 15, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon:
                      const Icon(Icons.phone, color: Colors.green, size: 26),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Call: ${_profileData.mobileNumber}')),
                    );
                  },
                ),
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.linkedin,
                      color: Color(0xFF0077B5), size: 26),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Open LinkedIn: ${_profileData.linkedinUrl}')),
                    );
                  },
                ),
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.instagram,
                      color: Color(0xFFE1306C), size: 26),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Open Instagram: ${_profileData.instagramUrl}')),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.email, color: Colors.blueGrey, size: 26),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Email: ${_profileData.email}')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutUsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoTile(Icons.business_center, "Experience", _profileData.experience),
          _buildInfoTile(Icons.handyman, "Skills", _profileData.skills),
          const SizedBox(height: 12),
          const Text(
            "About",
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
              _profileData.bio,
              style: const TextStyle(fontSize: 16, height: 1.4, color: Colors.black87),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueGrey, size: 22),
          const SizedBox(width: 8),
          Text(
            "$title: ",
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
