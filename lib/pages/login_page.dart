import 'package:dompet_iq/pages/screens/main_screen.dart';
import 'package:dompet_iq/services/google_auth_service.dart';
import 'package:dompet_iq/style/theme_app.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  static const String routeName = "login";
  LoginPage({super.key});

  final GoogleAuthService _authService = GoogleAuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/wallet.png", width: 300),
              SizedBox(height: 40),
              Text("Sign In", style: robotoSemibold42),
              SizedBox(height: 16),
              Text(
                "Use account to integrate online access.",
                style: poppinsRegular14,
              ),
              SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    final user = await _authService.signInWithGoogle();

                    if (user != null && context.mounted) {
                      context.pushReplacement(MainScreen.routeName);
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Login gagal: $e")),
                      );
                    }
                  }
                },
                icon: Image.asset(
                  "assets/images/google.png",
                  width: 24,
                  height: 24,
                ),
                label: Text(
                  "Sign in with Google",
                  style: poppinsMedium16.copyWith(color: whiteColor),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: petalRouge,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  elevation: 4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
