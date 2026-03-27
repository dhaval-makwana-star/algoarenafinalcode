import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';
import 'profile_setup_screen.dart';
import 'firestore_service.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreService _firestore = FirestoreService();

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        // 🔄 Auth loading
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // ❌ Not logged in → show login screen
        if (!authSnapshot.hasData) {
          return LoginScreen();
        }

        // ✅ User is logged in → check Firestore profile
        return FutureBuilder<bool>(
          future: _firestore.checkUserExists(),
          builder: (context, profileSnapshot) {
            if (profileSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            // ✅ Profile exists → Dashboard
            if (profileSnapshot.hasData && profileSnapshot.data == true) {
              return const DashboardScreen();
            }

            // 🆕 New user → Profile setup
            return const ProfileSetupScreen();
          },
        );
      },
    );
  }
}