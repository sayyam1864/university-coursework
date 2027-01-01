import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_practice/widgets/message_bubble.dart';

/// `ChatMessages` is responsible for listening to the 'chat' collection in
/// Firestore and rendering a scrolling list of chat messages.
///
/// Behavior and responsibilities:
/// - Subscribes to `chat` collection snapshots ordered by `createdAt`.
/// - Shows a loading indicator while data is being fetched.
/// - Renders `MessageBubble.first` for the first message in a sequence
///   (shows username and avatar) and `MessageBubble.next` for subsequent
///   messages from the same user (no avatar, modified bubble shape).
/// - Handles empty and error states with friendly messages.

class ChatMessages extends StatelessWidget {
  const ChatMessages({super.key});

  @override
  Widget build(BuildContext context) {
    // Resolve the currently authenticated user once for use in message rendering.
    // The `!` assumes this widget is only used when a user is signed in
    // (this is enforced by the app's routing in `main.dart`).
    final authenticatedUser = FirebaseAuth.instance.currentUser!;
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          // Listen to the `chat` collection. Messages are ordered by
          // `createdAt` descending so the newest messages appear first in
          // the query results. We set `reverse: true` on the ListView
          // below so that the newest messages are visually shown at the
          // bottom of the chat (typical chat UX).
          .collection('chat')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text('No messages found.'));
        }

        if (snapshot.hasError) {
          return Center(child: Text('An error occurred!'));
        }

        if (snapshot.hasData) {
          // `messages` is a list of QueryDocumentSnapshot objects from
          // Firestore. Because the query uses `descending: true`, index 0
          // contains the newest message.
          final messages = snapshot.data!.docs;
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 40, left: 13, right: 13),
            reverse: true,
            itemCount: messages.length,
            itemBuilder: (context, index) {
              //inal message = messages[index];
              //return Text(message.data()['text'] ?? 'No Text');
              // Extract the current and (optionally) the next message in the
              // list. Because the query is newest-first, `next` refers to the
              // message immediately older than the current one.
              final chatMessage = messages[index].data();
              final nexChatMessage = index + 1 < messages.length
                  ? messages[index + 1].data()
                  : null;

              // User id of the current message (fallback to empty string).
              final currentMessageUserId = chatMessage['userId'] ?? '';

              // User id of the next (older) message if available.
              final nextMessageUserId = nexChatMessage != null
                  ? nexChatMessage['userId'] ?? ''
                  : null;

              // Determine whether the next (older) message was sent by the
              // same user. If true, the current message is a continuation
              // in the sequence and can be rendered using
              // `MessageBubble.next` (no avatar/username shown).
              final nextUserIsSame =
                  nextMessageUserId != null &&
                  nextMessageUserId == currentMessageUserId;

              if (nextUserIsSame) {
                return MessageBubble.next(
                  // The message text; default to empty string if missing.
                  message: chatMessage['text'] ?? '',
                  // Determine whether the message was sent by the
                  // authenticated user to control alignment and styling.
                  isMe: authenticatedUser.uid == currentMessageUserId,
                );
              }

              // If the next message belongs to a different user (or does not
              // exist), render a `MessageBubble.first` which shows the
              // sender's avatar and username.
              return MessageBubble.first(
                userImage: chatMessage['userImage'] ?? '',
                username: chatMessage['username'] ?? 'Unknown',
                message: chatMessage['text'] ?? '',
                isMe: authenticatedUser.uid == currentMessageUserId,
              );
            }
          );
        }
        return Center(child: Text('Chat Messages will be displayed here'));
      },
    );
  }
}
