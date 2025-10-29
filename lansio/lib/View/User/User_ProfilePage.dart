import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lansio/View/User/User_editprofile.dart';
import 'package:url_launcher/url_launcher.dart';

class UserProfile {
  final String name;
  final String location;
  final String roleAndCompany;
  final String tagline;
  final String bio;
  final String mobileNumber;
  final String email;
  final String linkedinUrl;
  final String profileImage;
  final String coverImage;

  const UserProfile({
    required this.name,
    required this.location,
    required this.roleAndCompany,
    required this.tagline,
    required this.bio,
    required this.mobileNumber,
    required this.email,
    required this.linkedinUrl,
    required this.profileImage,
    required this.coverImage,
  });

  UserProfile copyWith({
    String? name,
    String? location,
    String? roleAndCompany,
    String? tagline,
    String? bio,
    String? mobileNumber,
    String? email,
    String? linkedinUrl,
    String? profileImage,
    String? coverImage,
  }) {
    return UserProfile(
      name: name ?? this.name,
      location: location ?? this.location,
      roleAndCompany: roleAndCompany ?? this.roleAndCompany,
      tagline: tagline ?? this.tagline,
      bio: bio ?? this.bio,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      profileImage: profileImage ?? this.profileImage,
      coverImage: coverImage ?? this.coverImage,
    );
  }
}

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  final UserProfile _profileData = const UserProfile(
    name: "Manish Roy",
    location: "Ambegaon, Pune",
    roleAndCompany: "Project Manager - Microsoft", // Example
    tagline:
        "Connecting builders & dreamers. Passionate about sustainable construction.",
    bio:
        "Experienced in residential and commercial projects, I specialize in bringing teams together. I build inspiring spaces.",
    mobileNumber: "+91 9876543210",
    email: "sakshi.sadgir@example.com",
    linkedinUrl: "https://www.linkedin.com/in/sakshi-sadgir",
    profileImage: "assets/userprofile.jpeg",
    coverImage: "assets/user.png",
  );

  void _showSettingsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text("Account Settings"),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const EditUserProfile(),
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
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Could not launch URL")));
    }
  }

  Future<void> _callNumber(String number) async {
    final telUrl = "tel:$number";
    await _launchUrl(telUrl);
  }

  Future<void> _sendEmail(String email) async {
    final emailUrl = "mailto:$email";
    await _launchUrl(emailUrl);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 1),
            _buildInfoCard(),
            const Divider(height: 10, thickness: 1, indent: 20, endIndent: 20),
            _buildAboutSection(),
            const SizedBox(height: 19),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    const double coverHeight = 115.0;
    const double profileRadius = 55.0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: coverHeight,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(1),
              bottomRight: Radius.circular(1),
            ),
            image: DecorationImage(
              image: AssetImage(_profileData.coverImage),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -profileRadius - -10,
          left: 0,
          right: 0,
          child: CircleAvatar(
            radius: profileRadius + 5,
            backgroundColor: Colors.white,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: CircleAvatar(
                radius: profileRadius,
                backgroundImage: AssetImage(_profileData.profileImage),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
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
            const SizedBox(height: 4),
            Text(
              _profileData.roleAndCompany,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.blueGrey,
              ),
            ),
            const SizedBox(height: 3),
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
            const SizedBox(height: 6),
            Text(
              _profileData.tagline,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Color(0xFF595959)),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.phone, color: Colors.green, size: 26),
                  onPressed: () => _callNumber(_profileData.mobileNumber),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.email,
                    color: Colors.blueGrey,
                    size: 26,
                  ),
                  onPressed: () => _sendEmail(_profileData.email),
                ),
                IconButton(
                  icon: const FaIcon(
                    FontAwesomeIcons.linkedin,
                    color: Color(0xFF0077B5),
                    size: 26,
                  ),
                  onPressed: () => _launchUrl(_profileData.linkedinUrl),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "About",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 7),
          Container(
            padding: const EdgeInsets.all(19),
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _profileData.bio,
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
                color: Colors.black87,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}
