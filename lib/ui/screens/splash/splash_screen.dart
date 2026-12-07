import 'dart:async';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/ui/screens/onboarding/providers/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterSplash();
  }

  Future<void> _navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    User? firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser != null) {
      var user = await FirebaseUtils.getUserFromFireStore(firebaseUser.uid);
      if (!mounted) return;

      if (user != null) {
        Provider.of<UserProvider>(context, listen: false).updateUser(user);
        Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
        return;
      }
    }

    Navigator.pushReplacementNamed(context, AppRoutes.onboardingRouteName);
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBgColor : AppColors.lightBgColor,
      body: Center(
        child: Image.asset(
          isDark ? AppAssets.eventlyLogoDark : AppAssets.eventlyLogo,
          width: 220,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}