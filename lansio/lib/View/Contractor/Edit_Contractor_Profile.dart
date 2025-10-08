import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';



class EditContractorProfile extends StatefulWidget {
  // Existing data if editing. This map is expected to contain:
  // 'name', 'location', 'about', 'imagePath', and 'coverImagePath'.
  final Map<String, dynamic>? profileData;

  const EditContractorProfile({super.key, this.profileData});

  @override
  State<EditContractorProfile> createState() => _EditContractorProfileState();
}

class _EditContractorProfileState extends State<EditContractorProfile> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _aboutController = TextEditingController();
  
  // State variables for profile and cover images
  File? _profileImageFile;
  File? _coverImageFile;

  @override
  void initState() {
    super.initState();
    // Initialize controllers and image files from existing profile data
    if (widget.profileData != null) {
      _nameController.text = widget.profileData!['name'] ?? '';
      _locationController.text = widget.profileData!['location'] ?? '';
      _aboutController.text = widget.profileData!['about'] ?? '';

      // Set initial profile image file if path exists
      final existingProfileImagePath = widget.profileData!['imagePath'];
      if (existingProfileImagePath != null) {
        _profileImageFile = File(existingProfileImagePath);
      }
      
      // Set initial cover image file if path exists
      final existingCoverImagePath = widget.profileData!['coverImagePath'];
      if (existingCoverImagePath != null) {
        _coverImageFile = File(existingCoverImagePath);
      }
    }
  }

  // --- Image Picking Functions ---

  Future<void> _pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _profileImageFile = File(picked.path);
      });
    }
  }

  Future<void> _pickCoverImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery); 
    if (picked != null) {
      setState(() {
        _coverImageFile = File(picked.path);
      });
    }
  }

  // --- Save Function ---

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final Map<String, dynamic> updatedProfile = {
        'name': _nameController.text.trim(),
        'location': _locationController.text.trim(),
        'about': _aboutController.text.trim(),
        // Save the new/updated file paths
        'imagePath': _profileImageFile?.path,
        'coverImagePath': _coverImageFile?.path,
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
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(widget.profileData == null ? 'Add Profile' : 'Edit Profile'),
      //   backgroundColor: const Color.fromARGB(255, 122, 115, 225),
      // ),

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: AppBar(
            centerTitle: true,
            title: Text("Update Details",style: TextStyle(fontWeight: FontWeight.w600,color: Color.fromARGB(255, 255, 255, 255)),),
            // 1. Set the background color to transparent
            backgroundColor: Colors.transparent,
            // 2. Remove the shadow (elevation)
            elevation: 0,

            // 3. Use the flexibleSpace property for the gradient
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    Color.fromARGB(255, 90, 161, 75), // A light green
                    Color.fromARGB(255, 70, 227, 78), // A darker green
                  ],
                ),
              ),
            ),
          ),),),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Cover Image Picker ---
              GestureDetector(
                onTap: _pickCoverImage,
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                    image: _coverImageFile != null
                        ? DecorationImage(
                            image: FileImage(_coverImageFile!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _coverImageFile == null
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.photo_library,
                                  color: Colors.grey, size: 40),
                              SizedBox(height: 8),
                              Text('Tap to set Cover Image',
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 30),

              // --- Profile Picture Picker ---
              Center(
                child: GestureDetector(
                  onTap: _pickProfileImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey.shade300,
                    // If a file is selected, use FileImage, otherwise the child icon appears
                    backgroundImage: _profileImageFile != null
                        ? FileImage(_profileImageFile!)
                        : null, 
                    child: (_profileImageFile == null)
                        ? const Icon(Icons.camera_alt,
                            color: Colors.grey, size: 40)
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // --- Form Fields ---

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
                  backgroundColor: const Color.fromARGB(255, 122, 115, 225),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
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
