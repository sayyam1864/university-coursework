import 'package:flutter/material.dart';

/// SplashView is a StatelessWidget that displays a loading screen
/// This screen is shown while the app initializes Firebase and checks user authentication status
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Set background color to match the app's primary theme color
      // Provides a consistent visual experience with the rest of the app
      backgroundColor: Theme.of(context).colorScheme.primary,
      
      // Center the loading indicator on the screen
      body: const Center(
        // Display a circular loading spinner to indicate that the app is initializing
        // This spinner animates automatically and provides visual feedback to the user
        // that the app is working and not frozen
        child: CircularProgressIndicator(),
      ),
    );
  }
}