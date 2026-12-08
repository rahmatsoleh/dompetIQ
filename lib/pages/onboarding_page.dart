import 'package:dompet_iq/pages/login_page.dart';
import 'package:dompet_iq/providers/OnBoardingProvider.dart';
import 'package:dompet_iq/style/theme_app.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class OnboardingPage extends StatelessWidget {
  static const String routeName = "onboarding";

  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool hasSeenOnBoarding = context.select<OnBoardingProvider, bool>(
      (provider) => provider.hasSeenOnboarding,
    );

    print("initial boarding: " + hasSeenOnBoarding.toString());

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [pinkMist, petalFrost],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/images/money.png", fit: BoxFit.contain),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 32,
                ),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Welcome", style: robotoSemibold32),
                    SizedBox(height: 32),
                    Text(
                      "Start taking control of your finances today. Record, understand, and manage every expense so you can live a more peaceful and purposeful life.",
                      style: poppinsRegular14,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 50),
                    TextButton(
                      onPressed: () {
                        // context.goNamed(LoginPage.routeName);
                        context.read<OnBoardingProvider>().completeOnboarding();
                        context.pushNamed(LoginPage.routeName);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: petalRouge,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              spreadRadius: 0,
                              blurRadius: 4,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          "Get Started",
                          style: poppinsRegular16.copyWith(color: whiteColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
