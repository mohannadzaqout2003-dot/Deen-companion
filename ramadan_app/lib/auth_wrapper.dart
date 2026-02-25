import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';import 'package:ramadan_app/features/home/presentation/screens/splash_screen.dart';
import 'package:ramadan_app/features/home/presentation/widgets/bottom_nav_bar.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // ⏳ أثناء التحقق
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // ✅ إذا المستخدم مسجل دخول
        if (snapshot.hasData) {
          return const MainNavigationScreen();
        }

        // ❌ إذا غير مسجل دخول
        return SplashScreen();
      },
    );
  }
}
