import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart'; // <-- add this in pubspec.yaml dependencies

class WorkerProfile {
  final String name;
  final String location;
  final double rating;
  final String bio;
  final List<String> skills;
  final String experience;
  final List<String> postUrls;

  const WorkerProfile({
    required this.name,
    required this.location,
    required this.rating,
    required this.bio,
    required this.skills,
    required this.experience,
    required this.postUrls,
  });
}

class WorkerProfileScreen extends StatefulWidget {
  const WorkerProfileScreen({super.key});

  @override
  State<WorkerProfileScreen> createState() => _WorkerProfileScreenState();
}

class _WorkerProfileScreenState extends State<WorkerProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  final Color primaryGreen = const Color(0xFF4CAF50);
  final Color lightGreen = const Color(0xFFC8E6C9);

  List<String> uploadedSamples = [];

  WorkerProfile _profileData = const WorkerProfile(
    name: "John Doe",
    location: "Mumbai, Maharashtra",
    rating: 4.7,
    bio:
        "Professional landscaper with 8 years of experience. Specializes in garden redesign and sustainable landscaping.",
    skills: ["Gardening", "Tree Planting", "Landscape Design"],
    experience: "8 Years",
    postUrls: [
      "https://images.unsplash.com/photo-1501004318641-b39e6451bec6",
      "https://images.unsplash.com/photo-1501004318641-b39e6451bec6",
    ],
  );

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _editProfileDialog() async {
    final nameController = TextEditingController(text: _profileData.name);
    final bioController = TextEditingController(text: _profileData.bio);

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: bioController, decoration: const InputDecoration(labelText: "Bio")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _profileData = WorkerProfile(
                  name: nameController.text,
                  location: _profileData.location,
                  rating: _profileData.rating,
                  bio: bioController.text,
                  skills: _profileData.skills,
                  experience: _profileData.experience,
                  postUrls: _profileData.postUrls,
                );
              });
              Navigator.pop(context);
            },
            child: const Text("Save "),
          ),
        ],
      ),
    );
  }

  Future<void> _pickWorkSample() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        uploadedSamples.add(picked.path);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Work sample uploaded!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreen,
      appBar: AppBar(
        backgroundColor: Colors.green.shade300.withOpacity(0.9),
        title: const Text("Worker Profile", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: _editProfileDialog,
          )
        ],
      ),
      body: FadeTransition(
        opacity: _fadeIn,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildProfileHeader(context),
              const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),
              _buildAboutMeSection(),
              const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),
              _buildSkillsSection(),
              const Divider(height: 20, thickness: 1, indent: 20, endIndent: 20),
              _buildPostsSection(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _pickWorkSample,
        icon: const Icon(Icons.upload),
        label: const Text('Upload Sample'),
        backgroundColor: primaryGreen,
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    const double coverHeight = 180.0;
    const double profilePictureRadius = 50.0;
    const double stackHeight = coverHeight + profilePictureRadius;

    return Column(
      children: [
        SizedBox(
          height: stackHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: coverHeight,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://images.unsplash.com/photo-1501004318641-b39e6451bec6"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: CircleAvatar(
                    radius: profilePictureRadius,
                    backgroundImage: const NetworkImage(
                        "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d"),
                    backgroundColor: Colors.grey.shade300,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(_profileData.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(_profileData.location,
            style: const TextStyle(fontSize: 16, color: Colors.black54)),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star_rounded, color: Colors.amber),
            Text('${_profileData.rating} Rating'),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutMeSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('About Me',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_profileData.bio, textAlign: TextAlign.justify),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Skills',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: _profileData.skills
                .map((s) => Chip(
                      label: Text(s),
                      backgroundColor: primaryGreen.withOpacity(0.8),
                      labelStyle: const TextStyle(color: Colors.white),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsSection() {
    final allSamples = [..._profileData.postUrls, ...uploadedSamples];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('My Work Samples',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 4, mainAxisSpacing: 4),
            itemCount: allSamples.length,
            itemBuilder: (_, i) {
              final url = allSamples[i];
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: url.startsWith('http')
                    ? Image.network(url, fit: BoxFit.cover)
                    : Image.file(File(url), fit: BoxFit.cover),
              );
            },
          ),
        ],
      ),
    );
  }
}