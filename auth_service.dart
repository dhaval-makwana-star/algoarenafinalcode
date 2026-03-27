import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // Email Signup
  Future<User?> signUp(String email, String password) async {
    try {
      final userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCred.user;
    } catch (e) {
      throw Exception("Signup failed: $e");
    }
  }

  // Email Login
  Future<User?> login(String email, String password) async {
    try {
      final userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCred.user;
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }

  // NEW Google Sign-In (v7 FIX)
  Future<User?> signInWithGoogle() async {
    try {
      // Initialize Google Sign-In
      await _googleSignIn.initialize();

      // Start sign-in flow
      final GoogleSignInAccount account =
      await _googleSignIn.authenticate();

      // Get tokens
      final GoogleSignInAuthentication auth = account.authentication;

      // Create credential
      final credential = GoogleAuthProvider.credential(
        idToken: auth.idToken,
      );

      // Firebase login
      final userCred =
      await _auth.signInWithCredential(credential);

      return userCred.user;
    } catch (e) {
      throw Exception("Google Sign-In failed: $e");
    }
  }

  // Logout
  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}