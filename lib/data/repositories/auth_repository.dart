// Import necessary packages and files.
// firebase_auth is for handling user authentication (login, signup, logout).
// cloud_firestore is for interacting with the Firestore database to store user data.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// The AuthRepository handles all communication with Firebase for authentication
// and user data storage in Firestore.
class AuthRepository {
  // Get instances of Firebase services.
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // A stream to listen to authentication state changes in real-time.
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // --- NEW METHOD to get user details ---
  // This method fetches the currently logged-in user's data from Firestore.
  Future<Map<String, dynamic>?> getUserDetails() async {
    // Get the current user from Firebase Auth.
    final User? currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      // If no user is logged in, there are no details to fetch.
      return null;
    }
    try {
      // Fetch the document from the 'users' collection using the user's UID.
      final DocumentSnapshot doc =
          await _firestore.collection('users').doc(currentUser.uid).get();
      // Return the document data as a Map.
      return doc.data() as Map<String, dynamic>?;
    } catch (e) {
      // Handle potential errors, e.g., network issues or permissions.
      print("Error fetching user details: $e");
      return null;
    }
  }

  // --- Login Method ---
  Future<void> login(String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      rethrow;
    }
  }

  // --- Signup Method ---
  Future<void> signup(String name, String email, String password) async {
    try {
      UserCredential userCredential =
          await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      String? uid = userCredential.user?.uid;
      if (uid != null) {
        await _firestore.collection('users').doc(uid).set({
          'name': name,
          'email': email,
          'createdAt': Timestamp.now(),
        });
      }
    } on FirebaseAuthException catch (e) {
      rethrow;
    }
  }

  // --- Logout Method ---
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      rethrow;
    }
  }
}
