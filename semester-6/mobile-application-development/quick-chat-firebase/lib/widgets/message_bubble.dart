 import 'package:flutter/material.dart';

/// A compact, reusable widget that displays a single chat message.
///
/// The widget supports two visual variants:
/// - `MessageBubble.first`: the first message in a sequence from a user.
///   This variant shows the sender's avatar and username above the message
///   bubble and draws the bubble with a "speaking edge" pointing to the
///   sender side.
/// - `MessageBubble.next`: a follow-up message from the same user. This
///   variant omits the avatar and username and draws a rounded bubble that
///   visually connects to the previous message.
///
/// Visual decisions and behavior:
/// - Alignment depends on `isMe`. Messages sent by the currently authenticated
///   user are aligned to the right; others are aligned to the left.
/// - The bubble's top corner uses `Radius.zero` for the speaking edge only
///   on the first message in the sequence to create a "tail" effect.
/// - `maxWidth` is constrained so long messages wrap and stay readable.
class MessageBubble extends StatelessWidget {
  /// Create a message bubble which is meant to be the first in the sequence.
  ///
  /// Provide `userImage` and `username` when using this constructor so the
  /// bubble can show the sender's avatar and name.
  const MessageBubble.first({
    super.key,
    required this.userImage,
    required this.username,
    required this.message,
    required this.isMe,
  }) : isFirstInSequence = true;

  /// Create a message bubble that continues the sequence.
  ///
  /// This constructor intentionally does not require `username` or
  /// `userImage` since follow-up messages hide that metadata.
  const MessageBubble.next({
    super.key,
    required this.message,
    required this.isMe,
  })  : isFirstInSequence = false,
        userImage = null,
        username = null;

  /// Whether this bubble is the first in a sequence of messages from the
  /// same user. When `true` we show avatar + username and render the bubble
  /// with a speaking edge. When `false` the bubble is rendered as a
  /// continuation with a simpler rounded shape.
  final bool isFirstInSequence;

  /// URL of the user's avatar image. Only present for the `first` variant.
  final String? userImage;

  /// Sender's username to display above the bubble (only for `first`).
  final String? username;

  /// Message text to display inside the bubble.
  final String message;

  /// Whether the message was sent by the current user. Controls alignment
  /// and color choices.
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        // Optional user avatar positioned slightly above the bubble. We use
        // a `Positioned` widget so the avatar can overlap the bubble area
        // and sit outside the normal Row/Column flow.
        if (userImage != null)
          Positioned(
            top: 15,
            // Align the avatar to the same side as the message sender.
            right: isMe ? 0 : null,
            child: CircleAvatar(
              backgroundImage: NetworkImage(userImage!),
              // Slightly transparent background to blend with theme.
              backgroundColor: theme.colorScheme.primary.withAlpha(180),
              radius: 23,
            ),
          ),

        // Main container to hold the message column and provide horizontal
        // spacing so space exists for the avatar.
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 46),
          child: Row(
            // Align the row to the left or right depending on the sender.
            mainAxisAlignment:
                isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment:
                    isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  // Provide extra vertical spacing above the first message in
                  // a sequence to visually separate different senders.
                  if (isFirstInSequence) const SizedBox(height: 18),

                  // Show username only for the first message in a sequence.
                  if (username != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 13, right: 13),
                      child: Text(
                        username!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color.fromARGB(221, 4, 52, 75),
                        ),
                      ),
                    ),

                  // The speech bubble itself.
                  Container(
                    decoration: BoxDecoration(
                      color: isMe
                          ? const Color.fromARGB(255, 125, 226, 244)
                          : theme.colorScheme.secondary.withAlpha(200),
                      // The "speaking edge" is created by making one of the
                      // top corners square (Radius.zero) when this is the
                      // first message in the sequence and aligning it to the
                      // sender's side.
                      borderRadius: BorderRadius.only(
                        topLeft: !isMe && isFirstInSequence
                            ? Radius.zero
                            : const Radius.circular(12),
                        topRight: isMe && isFirstInSequence
                            ? Radius.zero
                            : const Radius.circular(12),
                        bottomLeft: const Radius.circular(12),
                        bottomRight: const Radius.circular(12),
                      ),
                    ),

                    // Keep bubbles a readable width on wide screens.
                    constraints: const BoxConstraints(maxWidth: 200),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 14,
                    ),
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    child: Text(
                      message,
                      style: TextStyle(
                        // Slight line height improves multi-line readability.
                        height: 1.3,
                        color: isMe
                            ? Colors.black87
                            : theme.colorScheme.onSecondary,
                      ),
                      softWrap: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
