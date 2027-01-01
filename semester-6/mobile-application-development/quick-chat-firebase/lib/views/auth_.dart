import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_practice/widgets/user_image_picker.dart';

/// Global Firebase Authentication instance
/// This singleton instance is used throughout the app to manage user authentication
/// It persists across widget rebuilds and provides methods for sign in, sign up, and sign out
final _firebaseAuth = FirebaseAuth.instance;

/// AuthenticationView is a StatefulWidget that handles user login and signup
/// This widget displays a form where users can either:
/// 1. Login with existing email and password credentials
/// 2. Sign up by creating a new account with email, password, and profile image
class AuthenticationView extends StatefulWidget {
  const AuthenticationView({super.key});

  @override
  State<AuthenticationView> createState() => _AuthenticationViewState();
}

/// State class for AuthenticationView that manages authentication logic and UI state
/// This class handles form validation, Firebase authentication calls, image uploads,
/// and manages the UI state during the authentication process
class _AuthenticationViewState extends State<AuthenticationView> {
  /// GlobalKey for the Form widget
  /// This key is used to:
  /// - Validate all form fields at once
  /// - Trigger onSaved callbacks to collect form input values
  /// - Reset the form if needed
  final _formKey = GlobalKey<FormState>();

  /// Stores the email address entered by the user in the email TextFormField
  /// This value is populated when the form's onSaved callback is triggered
  var _enteredEmail = '';

  /// Stores the password entered by the user in the password TextFormField
  /// This value is populated when the form's onSaved callback is triggered
  var _enteredPassword = '';

  // Created username derived from the entered email during signup.
  // NOTE: this is a simple derivation (substring before '@') and may be
  // changed later to allow user-provided display names or to enforce uniqueness.
  var _createdUsername = '';

  /// Stores the image file selected by the user during signup
  /// Nullable (File?) because no image is selected during login mode
  /// This image is uploaded to Firebase Storage after the user account is created
  File? _selectedImage;

  /// Boolean flag that controls whether to show a loading spinner during authentication
  /// Set to true when sign in/up request is in progress
  /// Set to false when the request completes (success or error)
  /// Used to disable form inputs and show loading feedback to the user
  var _isAuthenticating = false;

  /// Boolean flag that toggles between login and signup modes
  /// true = User is in login mode (existing users sign in)
  /// false = User is in signup mode (new users create account)
  /// Determines which form fields are shown (image picker only in signup)
  /// Determines which authentication method is called (signIn vs createUser)
  var _isLogedIn = true;

  /// Submits the form for authentication (login or signup)
  /// This method:
  /// 1. Validates all form fields
  /// 2. Checks if image is selected (required for signup)
  /// 3. Collects form input values
  /// 4. Calls appropriate Firebase authentication method
  /// 5. Uploads profile image to Firebase Storage (signup only)
  /// 6. Displays error messages if authentication fails
  void _submitForm() async {
    // Validate all TextFormFields in the form
    // Returns true if all validators return null, false otherwise
    final isValid = _formKey.currentState!.validate();

    // For signup mode, ensure BOTH:
    // 1. Form is valid (isValid == true)
    // 2. User has selected an image (!_isLogedIn && _selectedImage == null checks both conditions)
    // If either condition is not met, show error message and exit
    if (!isValid || !_isLogedIn && _selectedImage == null) {
      // Clear any previously shown snackbars to avoid stacking multiple messages
      ScaffoldMessenger.of(context).clearSnackBars();

      // Display error message to user that image must be selected for signup
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please pick an image.')));

      // Exit the method early without proceeding to authentication
      return;
    }

    // Trigger onSaved callbacks for all TextFormField widgets
    // This populates _enteredEmail and _enteredPassword with user input
    _formKey.currentState!.save();

    try {
      // Update UI state to show loading spinner
      // This prevents users from tapping buttons multiple times during authentication
      setState(() {
        _isAuthenticating = true;
      });

      // Branch 1: User is in LOGIN mode
      if (_isLogedIn) {
        // Call Firebase signInWithEmailAndPassword to authenticate existing user
        // This method:
        // - Verifies the email and password are correct
        // - Logs the user in if credentials are valid
        // - Throws FirebaseAuthException if credentials are invalid
        // The returned userCredentials object contains info about authenticated user
        // but we don't need to use it here (navigation happens in main.dart via StreamBuilder)
        final userCredentials = await _firebaseAuth.signInWithEmailAndPassword(
          email: _enteredEmail,
          password: _enteredPassword,
        );
      }
      // Branch 2: User is in SIGNUP mode
      else {
        // Call Firebase createUserWithEmailAndPassword to create new user account
        // This method:
        // - Validates email format and password strength
        // - Creates new user account in Firebase Authentication
        // - Throws FirebaseAuthException if email already exists or invalid
        // - Returns UserCredential object containing the newly created User
        final userCredentials = await _firebaseAuth
            .createUserWithEmailAndPassword(
              email: _enteredEmail,
              password: _enteredPassword,
            );

        // Derive a simple username from the email address.
        // This takes the portion before the '@' (e.g., 'alice' from 'alice@example.com').
        // Pros: quick default display name. Cons: not guaranteed unique and may include
        // unwanted characters — consider prompting the user for a display name later.
        _createdUsername = _enteredEmail.split('@')[0];

        /// Upload user's selected profile image to Firebase Storage
        /// This section handles image persistence so user's profile picture
        /// is stored and can be retrieved later for display in chat

        // Get instance of Firebase Storage service
        FirebaseStorage storage = FirebaseStorage.instance;

        // Create a reference path for storing the image
        // Structure: user_images/{userId}.jpg
        // Uses the newly created user's UID as filename to keep images organized
        // and ensure each user has a unique image
        final ref = storage
            .ref() // Root reference to storage
            .child('user_images') // Create/access user_images folder
            .child(
              '${userCredentials.user!.uid}.jpg',
            ); // Use user ID as filename

        // Upload the selected image file to the Firebase Storage path
        // putFile() sends the image to Firebase Storage and waits for completion
        // Throws exception if upload fails (network error, storage full, etc.)
        await ref.putFile(_selectedImage!);

        // Retrieve the public download URL of the uploaded image
        // This URL can be stored in Firestore and used to display the image later
        // The URL is permanent and can be accessed from anywhere
        final imageUrl = await ref.getDownloadURL();

        // Persist additional user profile information in Firestore.
        // Document path: 'users/{uid}'.
        // Stored fields:
        //  - username: derived username (for display in chat lists/messages)
        //  - email: user's email (useful for account management)
        //  - image_url: download URL for the profile picture
        //
        // Considerations:
        //  - In a production app, validate/normalize these values and handle write failures.
        //  - You may want to index or secure this collection via Firestore rules.
        await FirebaseFirestore.instance
            .collection('users') // Access 'users' collection
            .doc(userCredentials.user!.uid) // Document for the new user
            .set({
              // Set data for the user document
              'username': _createdUsername, // Store username
              'email': _enteredEmail, // Store user's email
              'image_url': imageUrl, // Store profile image URL
            });
      }
    }
    // Catch Firebase authentication errors and display user-friendly messages
    on FirebaseAuthException catch (error) {
      // Clear any previously shown snackbars to avoid multiple messages
      ScaffoldMessenger.of(context).clearSnackBars();

      // Display error message to user
      // error.message contains Firebase's error description (e.g., "user-not-found", "wrong-password")
      // The ?? operator provides a fallback message if error.message is null
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message ?? 'Authentication failed.')),
      );

      // Hide loading indicator since authentication attempt has failed
      // This re-enables form inputs so user can try again
      setState(() {
        _isAuthenticating = false;
      });
    }
  }

  /// Toggles between login and signup modes
  /// This method switches the _isLogedIn flag and rebuilds the widget
  /// to show/hide signup-specific UI elements (image picker, different button text)
  void _checkLogin() {
    setState(() {
      // Flip the boolean flag to switch modes
      // true <-> false
      _isLogedIn = !_isLogedIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// Set background color to match the app's primary theme color
      /// This creates visual consistency throughout the app
      backgroundColor: Theme.of(context).colorScheme.primary,

      /// AppBar displayed at the top of the screen
      appBar: AppBar(
        /// Use inverse primary color for AppBar to create visual contrast with body
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        /// Display title in the AppBar
        title: const Text('User Authentication'),
      ),

      /// Main body of the authentication screen
      body: Center(
        /// SingleChildScrollView allows content to scroll if it exceeds screen height
        /// This prevents overflow errors when keyboard appears on small screens
        child: SingleChildScrollView(
          /// Column to stack widgets vertically
          child: Column(
            /// Center content horizontally on the screen
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// App logo/branding image
              /// Displayed at the top of the authentication form
              /// Helps users recognize the app and makes UI more visually appealing
              Container(
                /// Add spacing around the image to prevent it from touching edges
                margin: const EdgeInsets.only(
                  bottom: 10,
                  top: 10,
                  left: 10,
                  right: 10,
                ),

                /// Load and display the app logo from assets
                /// The image is set to 200 pixels wide
                child: Image.asset('assets/images/quick_chat.png', width: 200),
              ),

              /// Main authentication form wrapped in a Card widget
              /// Card provides visual elevation and padding for the form
              Card(
                /// Add consistent spacing around the card
                margin: const EdgeInsets.all(20),

                /// ScrollView inside the card to handle form overflow
                /// Allows form to scroll if it becomes too tall (e.g., when errors appear)
                child: SingleChildScrollView(
                  /// Add padding inside the card for better spacing
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),

                    /// Form widget wraps input fields
                    /// Uses _formKey to validate and collect form data
                    child: Form(
                      key: _formKey,

                      /// Column to stack form fields vertically
                      child: Column(
                        /// Keep column size minimal to prevent excessive spacing
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          /// Image picker widget - only shown in signup mode
                          /// Hidden when user is in login mode (_isLogedIn == true)
                          if (!_isLogedIn)
                            UserImagePicker(
                              /// Callback function that receives the selected image from UserImagePicker
                              /// Updates _selectedImage state variable with the picked image
                              onImagePicked: (pickedImage) {
                                _selectedImage = pickedImage;
                              },
                            ),

                          /// Email input field
                          /// Allows user to enter email address for login/signup
                          TextFormField(
                            /// Display label above input field
                            decoration: const InputDecoration(
                              labelText: 'Email Address',
                            ),

                            /// Use email keyboard layout on mobile devices
                            /// Shows @ symbol and .com button for easier input
                            keyboardType: TextInputType.emailAddress,

                            /// Disable auto-correction for email addresses
                            autocorrect: false,

                            /// Don't capitalize first letter (emails are typically lowercase)
                            textCapitalization: TextCapitalization.none,

                            /// Validate email format when form is submitted
                            validator: (value) {
                              /// Check if value is null or empty
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter an email address.';
                              }

                              /// Check if email contains @ symbol (required for valid email)
                              if (!value.contains('@')) {
                                return 'Please enter a valid email address.';
                              }

                              /// Check if email contains . (domain extension required)
                              if (!value.contains('.')) {
                                return 'Please enter a valid email address.';
                              }

                              /// Return null to indicate validation passed
                              return null;
                            },

                            /// Save the entered email when form.save() is called
                            /// Triggered in _submitForm() method
                            onSaved: (value) {
                              _enteredEmail = value!;
                            },
                          ),

                          /// Password input field
                          /// Allows user to enter password for login/signup
                          TextFormField(
                            /// Display label above input field
                            decoration: const InputDecoration(
                              labelText: 'Password',
                            ),

                            /// Hide password characters for security
                            /// Shows dots/asterisks instead of actual characters
                            obscureText: true,

                            /// Validate password strength when form is submitted
                            validator: (value) {
                              /// Check if password is null or shorter than 6 characters
                              /// Firebase requires minimum 6 character passwords
                              if (value == null || value.trim().length < 6) {
                                return 'Password must be at least 6 characters long.';
                              }

                              /// Return null to indicate validation passed
                              return null;
                            },

                            /// Save the entered password when form.save() is called
                            /// Triggered in _submitForm() method
                            onSaved: (value) {
                              _enteredPassword = value!;
                            },
                          ),

                          /// Add vertical spacing between password field and buttons
                          const SizedBox(height: 20),

                          /// Show loading spinner while authentication is in progress
                          /// Hidden when _isAuthenticating is false
                          /// Provides visual feedback that app is processing the request
                          if (_isAuthenticating)
                            const CircularProgressIndicator(),

                          /// Submit button (Login or SignUp)
                          /// Only shown when authentication is not in progress
                          /// Label changes based on current mode (Login vs SignUp)
                          if (!_isAuthenticating)
                            ElevatedButton(
                              /// Trigger form submission when button is tapped
                              onPressed: _submitForm,

                              /// Style the button with primary container color
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                              ),

                              /// Display different text based on login/signup mode
                              /// Shows "Login" when _isLogedIn is true
                              /// Shows "SignUp" when _isLogedIn is false
                              child: Text(_isLogedIn ? 'Login' : 'SignUp'),
                            ),

                          /// Toggle button to switch between login and signup modes
                          /// Only shown when authentication is not in progress
                          /// Allows users to easily switch between modes
                          if (!_isAuthenticating)
                            TextButton(
                              /// Call _checkLogin() to toggle between modes
                              onPressed: _checkLogin,

                              /// Display different text based on current mode
                              /// Shows "Create new account" in login mode (encourage signup)
                              /// Shows "I already have an account. Login" in signup mode (encourage login)
                              child: Text(
                                _isLogedIn
                                    ? 'Create new account'
                                    : 'I already have an account. Login',
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
