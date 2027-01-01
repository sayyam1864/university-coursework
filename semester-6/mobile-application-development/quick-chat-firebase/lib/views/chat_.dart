import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_practice/widgets/chat_messages.dart';
import 'package:flutter_practice/widgets/new_message.dart';

/// `ChatView` is the main chat screen presented to authenticated users.
///
/// Responsibilities:
/// - Initialize push notifications (subscribe to the `chat` topic).
/// - Provide UI for viewing messages and composing new ones.
/// - Allow user to sign out.
class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {

  void setPushNotification() async {
    // Initialize Firebase Cloud Messaging for this device and subscribe
    // to the shared `chat` topic so the server can broadcast messages.
    final fcm = FirebaseMessaging.instance;

    // Request notification permissions from the user (iOS / web prompts)
    await fcm.requestPermission();

    // Subscribe to topic to receive chat notifications sent from Cloud Functions
    fcm.subscribeToTopic('chat');

    // Optional: get device token for debugging or targeted messages
    // final token = await fcm.getToken();
    // print('FCM Token: $token');
  }

  @override
  initState(){
    super.initState();
    setPushNotification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Set background color to match the app's primary theme color
      backgroundColor: Theme.of(context).colorScheme.primary,

      // AppBar at the top of the screen with title and logout button
      appBar: AppBar(
        // Use the inverse primary color for the AppBar to create visual contrast
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        // Display app title in the AppBar
        title: const Text('Quick Chat'),

        // Add action buttons to the AppBar (aligned to the right side)
        actions: [
          // Logout button that signs out the current user
          IconButton(
            // onPressed callback: triggers when user taps the logout button
            onPressed: () {
              // Sign out the current user from Firebase Authentication
              // This will trigger authStateChanges() stream in main.dart
              // which will navigate the user back to the AuthenticationView
              FirebaseAuth.instance.signOut();
            },

            // Display exit/logout icon
            icon: const Icon(Icons.exit_to_app),
          ),
        ],
      ),

      // Main body of the chat screen
      body: Column(
        children: const [
          // Expanded widget to make ChatMessages take up available space
          Expanded(child: ChatMessages()),

          // NewMessage widget for composing and sending new chat messages
          NewMessage(),
        ],
      ),
    );
  }
}
