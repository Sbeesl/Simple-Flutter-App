import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

 // Root StatefulWidget - manages global app state including theme and profile data
 class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
 }

 class _MyAppState extends State<MyApp> {
  // Track whether dark mod is active
  bool isDarkMode = false;

  // Stores the user's display name - can be updated dynamically
  String userName = 'John Doe';

// Stores the user's designation - can be updated dynamically
  String userDesignation = 'Flutter Developer | CS Student';

  // Flips the theme and triggers a rebuild of the whole app
  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  // Updates the profile name and designation and triggers a rebuild
  void updateProfile(String name, String designation) {
    setState(() {
      userName = name;
      userDesignation = designation;
    });
  }

  @override
  Widget build(BuildContext context) {
    // MaterialApp applies the theme globally based on isDarkmode
    return MaterialApp(
      title: 'My Profile App',
      debugShowCheckedModeBanner: false,
      // Ternary operator switches between dark and light theme
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      // Pass all state and callbacks down to HomeScreen
      home: HomeScreen(
        toggleTheme: toggleTheme,
        userName: userName,
        userDesignation: userDesignation,
        updateProfile: updateProfile,
        ),
      );
  }
 }