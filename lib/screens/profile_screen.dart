import 'package:flutter/material.dart';

// ProfileScreen displays user info and allows editing via a form
class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userDesignation;
  final Function(String, String) updateProfile;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.userDesignation,
    required this.updateProfile,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Controllers hold the text field values for name and designation
  late TextEditingController nameController;
  late TextEditingController designationController;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with the current profile values
    nameController = TextEditingController(text: widget.userName);
    designationController = TextEditingController(text: widget.userDesignation);
  }

  @override
  void dispose() {
    // Clean up controllers when the screen is removed
    nameController.dispose();
    designationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // CircleAvatar displays the profile picture
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/seed/profile/200',
                ),
              ),
              const SizedBox(height: 16),
              // Editable name field
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                ),
              ),
              const SizedBox(height: 8),
              // Editable designation field
              TextField(
                controller: designationController,
                decoration: const InputDecoration(
                  labelText: 'Designation',
                ),
              ),
              const SizedBox(height: 24),
              // Save button calls updateProfile with new values
              ElevatedButton(
                onPressed: () {
                  widget.updateProfile(
                    nameController.text,
                    designationController.text,
                  );
                  Navigator.pop(context);
                },
                child: const Text('Save & Go Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}