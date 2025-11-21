import 'package:appmate/Constants/app_text.dart';
import 'package:appmate/Screens/Auth/Onboarding/onboarding_screens.dart';

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to HomeScreen after 2 seconds
    Future.delayed(const Duration(seconds: 4), () =>
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen(),),
        ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle();
    MediaQuery.of(context).size.width;
    MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: color.kBackgroundColor,
      body: Center(
        child: Column(
          children: [
            const Expanded(child: SizedBox(height: 150,)),
            Image.asset('assets/images/bag.png',
                color: color.kPrimaryColor,
                width: 100, height: 100),
            const SizedBox(height: 20),
            Text('ShopMate',
                style: style.kTitleLarge),
            const Expanded(child: SizedBox(height: 300,)),
            Padding(
              padding: const EdgeInsets.only(bottom: 70),
              child: Text(
                'Find your Fit!',
                style: style.kTitleSmall),
            ),
          ],
        ),
      ),
    );
  }
}
