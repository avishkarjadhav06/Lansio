import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class EditUserProfile extends StatefulWidget {
  final Map<String, dynamic>? profileData;

  const EditUserProfile({super.key, this.profileData});

  @override
  State<EditUserProfile> createState() => _EditUserProfileState();
}

class _EditUserProfileState extends State<EditUserProfile> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _linkedinController = TextEditingController();
  final TextEditingController _telephoneController = TextEditingController();
  final TextEditingController _jobInfoController = TextEditingController();

  File? _profileImageFile;
  File? _coverImageFile;

  @override
  void initState() {
    super.initState();
    if (widget.profileData != null) {
      _nameController.text = widget.profileData!['name'] ?? '';
      _locationController.text = widget.profileData!['location'] ?? '';
      _bioController.text = widget.profileData!['bio'] ?? '';
      _emailController.text = widget.profileData!['email'] ?? '';
      _mobileController.text = widget.profileData!['mobileNumber'] ?? '';
      _linkedinController.text = widget.profileData!['linkedin'] ?? '';
      _telephoneController.text = widget.profileData!['telephone'] ?? '';
      _jobInfoController.text = widget.profileData!['jobInfo'] ?? '';

      final profilePath = widget.profileData!['profileImage'];
      if (profilePath != null && profilePath.isNotEmpty) {
        _profileImageFile = File(profilePath);
      }

      final coverPath = widget.profileData!['coverImage'];
      if (coverPath != null && coverPath.isNotEmpty) {
        _coverImageFile = File(coverPath);
      }
    }
  }

  Future<void> _pickImage(bool isProfile) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        if (isProfile) {
          _profileImageFile = File(picked.path);
        } else {
          _coverImageFile = File(picked.path);
        }
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final updatedProfile = {
        'name': _nameController.text.trim(),
        'location': _locationController.text.trim(),
        'bio': _bioController.text.trim(),
        'email': _emailController.text.trim(),
        'mobileNumber': _mobileController.text.trim(),
        'linkedin': _linkedinController.text.trim(),
        'telephone': _telephoneController.text.trim(),
        'jobInfo': _jobInfoController.text.trim(),
        'profileImage': _profileImageFile?.path,
        'coverImage': _coverImageFile?.path,
      };
      Navigator.pop(context, updatedProfile);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _linkedinController.dispose();
    _telephoneController.dispose();
    _jobInfoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appGreen = const Color.fromARGB(255, 33, 111, 37);
    final fieldFillColor = Colors.white;
    final fieldBorderColor = Colors.grey.shade300;
    final fieldIconColor = Colors.grey.shade700;
    final sectionCardColor = Colors.grey.shade100;
    final titleTextColor = Colors.grey.shade900;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 1,
        centerTitle: true,
        leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
        Navigator.pop(context); // Go back to previous screen
      },
  ),
        title: Text(
          widget.profileData == null ? 'Add Profile' : 'Edit Profile',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        backgroundColor: appGreen,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 19),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildImageCircle(
                    onTap: () => _pickImage(false),
                    file: _coverImageFile,
                    icon: Icons.photo_library,
                    label: "Cover",
                  ),
                  const SizedBox(width: 30),
                  _buildImageCircle(
                    onTap: () => _pickImage(true),
                    file: _profileImageFile,
                    icon: Icons.camera_alt,
                    label: "Profile",
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Card(
                color: sectionCardColor,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Personal Info",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: titleTextColor,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTextField(_nameController, 'Full Name', Icons.person, fieldFillColor, fieldBorderColor, fieldIconColor),
                      const SizedBox(height: 12),
                      _buildTextField(_jobInfoController, 'Job / Work Info', Icons.work_outline, fieldFillColor, fieldBorderColor, fieldIconColor),
                      const SizedBox(height: 12),
                      _buildTextField(_bioController, 'Bio (short one-liner)', Icons.info_outline, fieldFillColor, fieldBorderColor, fieldIconColor, maxLines: 1),
                      const SizedBox(height: 12),
                      _buildTextField(_locationController, 'Location', Icons.location_on, fieldFillColor, fieldBorderColor, fieldIconColor),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Card(
                color: sectionCardColor,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Contact & Links",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: titleTextColor,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(_emailController, 'Email', Icons.email, fieldFillColor, fieldBorderColor, fieldIconColor),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildTextField(_mobileController, 'Mobile', Icons.phone, fieldFillColor, fieldBorderColor, fieldIconColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(_telephoneController, 'Telephone', Icons.phone_android, fieldFillColor, fieldBorderColor, fieldIconColor),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildTextField(_linkedinController, 'LinkedIn URL', Icons.link, fieldFillColor, fieldBorderColor, fieldIconColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 2,
                    backgroundColor: appGreen,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  onPressed: _saveProfile,
                  child: Text(
                    widget.profileData == null ? 'Save' : 'Save Changes',
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageCircle({
    required VoidCallback onTap,
    required File? file,
    required IconData icon,
    required String label,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: Colors.green.shade200, width: 2.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 36,
              backgroundColor: Colors.white,
              backgroundImage: file != null ? FileImage(file) : null,
              child: file == null
                  ? Icon(icon, color: Colors.green.shade700, size: 22)
                  : null,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: Colors.green.shade700,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label,
      IconData icon,
      Color fillColor,
      Color borderColor,
      Color iconColor,
      {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: iconColor, size: 22),
        labelText: label,
        labelStyle: TextStyle(color: iconColor, fontSize: 14, fontWeight: FontWeight.w600),
        filled: true,
        fillColor: fillColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: borderColor)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.green.shade700, width: 2.0)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: borderColor, width: 1.0)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      ),
      validator: (value) => value!.isEmpty ? 'Please enter $label' : null,
    );
  }
}