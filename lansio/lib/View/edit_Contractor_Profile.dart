import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class EditContractorProfile extends StatefulWidget {
  final Map<String, dynamic>? profileData; // Existing data if editing

  const EditContractorProfile({super.key, this.profileData});

  @override
  State<EditContractorProfile> createState() => _EditContractorProfileState();
}

class _EditContractorProfileState extends State<EditContractorProfile> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _aboutController = TextEditingController();
  File? _imageFile;

  @override
  void initState() {
    super.initState();
    if (widget.profileData != null) {
      _nameController.text = widget.profileData!['name'] ?? '';
      _locationController.text = widget.profileData!['location'] ?? '';
      _aboutController.text = widget.profileData!['about'] ?? '';
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final Map<String, dynamic> updatedProfile = {
        'name': _nameController.text.trim(),
        'location': _locationController.text.trim(),
        'about': _aboutController.text.trim(),
        'imagePath': _imageFile?.path,
      };

      // Return updated profile data back to previous page
      Navigator.pop(context, updatedProfile);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.profileData == null
              ? 'Profile Created Successfully!'
              : 'Profile Updated Successfully!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.profileData == null ? 'Add Profile' : 'Edit Profile'),
        backgroundColor: const Color.fromARGB(255, 120, 218, 188),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Profile Picture
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: _imageFile != null
                      ? FileImage(_imageFile!)
                      : (widget.profileData?['imagePath'] != null
                          ? FileImage(File(widget.profileData!['imagePath']))
                          : null),
                  child: (_imageFile == null &&
                          widget.profileData?['imagePath'] == null)
                      ? const Icon(Icons.camera_alt, color: Colors.grey, size: 40)
                      : null,
                ),
              ),
              const SizedBox(height: 25),

              // Name
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Enter your name' : null,
              ),
              const SizedBox(height: 15),

              // Location
              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: 'Location',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Enter your location' : null,
              ),
              const SizedBox(height: 15),

              // About
              TextFormField(
                controller: _aboutController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'About You / Company',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  alignLabelWithHint: true,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please write something about you' : null,
              ),
              const SizedBox(height: 30),

              // Save Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 120, 218, 188),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _saveProfile,
                child: Text(
                  widget.profileData == null ? 'Create Profile' : 'Save Changes',
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

