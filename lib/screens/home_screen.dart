import 'package:flutter/material.dart';
import 'profile_screen.dart';

// HomeScreen accepts toggleTheme, profile data, and updateProfile as parameters
class HomeScreen extends StatelessWidget {
  final VoidCallback toggleTheme;
  final String userName;
  final String userDesignation;
  final Function(String, String) updateProfile;

  const HomeScreen({
    super.key,
    required this.toggleTheme,
    required this.userName,
    required this.userDesignation,
    required this.updateProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
        actions: [
          //Theme toggle button in the top right corner
          IconButton(
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Toggle Theme',
            onPressed: toggleTheme,
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            // Welcome message
            const Text(
              'Welcome to My Profile App',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // Navigate to ProfileScreen, passing profile data and updateProfile
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfileScreen(
                      userName: userName,
                      userDesignation: userDesignation,
                      updateProfile: updateProfile,
                      ),
                    ),
                  );
                },
                child: const Text('View Profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}