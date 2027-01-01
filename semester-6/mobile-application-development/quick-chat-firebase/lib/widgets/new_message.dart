import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// `NewMessage` provides the UI and logic for composing and sending a chat message.
///
/// Responsibilities:
/// - Accepts user text input.
/// - Fetches the current user's profile data (username, image) from Firestore.
/// - Writes a new chat document to the `chat` collection with metadata:
///   `text`, `createdAt`, `userId`, `username`, and `userImage`.

class NewMessage extends StatefulWidget {
  const NewMessage({super.key});

  @override
  State<NewMessage> createState() => _NewMessageState();
}

class _NewMessageState extends State<NewMessage> {
  final _controller = TextEditingController();
  // The TextEditingController holds the current value of the input field and
  // allows programmatic clearing and cursor control. We must dispose it in
  // `dispose()` to avoid memory leaks when the widget is removed.

  void _sendMessage() async {
    // Read the typed message from the TextField controller
    final message = _controller.text;

    // Ignore empty or whitespace-only messages
    if (message.trim().isEmpty) {
      return;
    }

    // Close the soft keyboard as we send the message
    FocusScope.of(context).unfocus();

    // Clear the local text field immediately to provide fast UX feedback
    _controller.clear();

    // Resolve the currently authenticated user
    final currentUser = FirebaseAuth.instance.currentUser;

    // Fetch user's profile information from Firestore (username, image)
    // so that the chat message contains display metadata.
    final userData = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser!.uid)
        .get();

    // Persist a new document in the `chat` collection. The server-side
    // timestamp (`createdAt`) is stored using `Timestamp.now()` so messages
    // can be ordered by creation time.
    FirebaseFirestore.instance.collection('chat').add({
      'text': message,
      'createdAt': Timestamp.now(),
      'userId': currentUser.uid,
      'username': userData.data()!['username'],
      'userImage': userData.data()!['image_url'],
    });

    // Defensive cleanup: ensure keyboard closed and input cleared.
    FocusScope.of(context).unfocus();
    _controller.clear();
  }

  @override
  void dispose() {
    // Dispose the controller when the widget is destroyed to free resources.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 1, bottom: 14),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              // Use sentence capitalization so new messages start with
              // an uppercase letter automatically on supported keyboards.
              textCapitalization: TextCapitalization.sentences,

              // Enable helpful typing features; these are user-facing and
              // should be adapted if you need strict message formatting.
              autocorrect: true,
              enableSuggestions: true,

              // Localized hint shown when the field is empty.
              decoration: const InputDecoration(labelText: 'Send a message...'),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: _sendMessage,
            // Use the inversePrimary color so the button contrasts against
            // the primary background used on the chat screen.
            color: Theme.of(context).colorScheme.inversePrimary,
          ),
        ],
      ),
    );
  }
}
