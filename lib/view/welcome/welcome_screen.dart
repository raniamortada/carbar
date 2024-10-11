
import 'package:carbar/view/on_boarding/onboarding_screen.dart';
import 'package:flutter/material.dart';

class WelcomeAnmationLogoScreen extends StatefulWidget {
  const WelcomeAnmationLogoScreen({super.key});

  @override
  State<WelcomeAnmationLogoScreen> createState() => _WelcomeAnmationLogoScreenState();
}

class _WelcomeAnmationLogoScreenState extends State<WelcomeAnmationLogoScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/SVG/images/Welcome animation logo.svg'), // Add your image asset here
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}