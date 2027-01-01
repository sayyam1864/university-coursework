import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

/// `UserImagePicker` is a small reusable widget used during signup to allow
/// users to choose a profile image. It presents a circular preview and a
/// button to capture an image using the device camera. The selected image
/// file is returned to the parent via the `onImagePicked` callback.
///
/// Design notes:
/// - We intentionally limit `maxWidth` and `imageQuality` during capture to
///   reduce upload size and memory usage. For avatars a small, compressed
///   image is sufficient and faster to upload.
/// - This widget does not upload the image itself; it only provides the
///   local `File` back to the parent so higher-level code can control
///   storage and Firestore writes (separation of concerns).
class UserImagePicker extends StatefulWidget {
  const UserImagePicker({super.key, required this.onImagePicked});

  /// Callback invoked after the user picks or captures an image. The
  /// provided `File` points to a temporary local copy of the image.
  final void Function(File pickedImage) onImagePicked;

  @override
  State<UserImagePicker> createState() => _UserImagePickerState();
}

/// State for `UserImagePicker` that manages the current selected image and
/// the interaction with the `image_picker` plugin.
class _UserImagePickerState extends State<UserImagePicker> {
  // Local file reference for the currently selected image. Null while the
  // user hasn't picked an image yet.
  File? _selectedImage;

  /// Launches the device camera to capture an image.
  ///
  /// Implementation details:
  /// - `maxWidth` and `imageQuality` are provided to reduce the captured
  ///   image size. This helps keep upload times and memory usage low.
  /// - The ImagePicker returns `null` when the user cancels; we handle that
  ///   case gracefully and do not call the parent's callback.
  void _pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      // Use the device camera. To support gallery selection, change to
      // `ImageSource.gallery` or add a chooser UI.
      source: ImageSource.camera,

      // Limit the image width so avatars remain small.
      maxWidth: 150,

      // Compress image to reduce file size. 50 is a reasonable tradeoff
      // between quality and upload size for small profile pictures.
      imageQuality: 50,
    );

    // User canceled the picker.
    if (pickedImage == null) return;

    // Convert the picked path to a File object for later upload.
    final pickedFile = File(pickedImage.path);

    // Update local preview state and notify the parent widget via the
    // provided callback so it can decide when/how to upload/store the file.
    setState(() {
      _selectedImage = pickedFile;
    });

    widget.onImagePicked(pickedFile);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Circular preview shows the selected image if available, otherwise
        // a neutral placeholder background.
        CircleAvatar(
          radius: 40,
          backgroundColor: Colors.grey,
          foregroundImage: _selectedImage != null ? FileImage(_selectedImage!) : null,
        ),

        // Button triggers camera capture. Using `TextButton.icon` provides a
        // compact and accessible control with both icon and label.
        TextButton.icon(
          onPressed: _pickImage,
          icon: const Icon(Icons.image),
          label: Text(
            'Add Image',
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
        ),
      ],
    );
  }
}
