import 'package:flutter/material.dart';

import '../Constants/app_text.dart';

class OnboardPage extends StatelessWidget {
  final   styles = AppTextStyle();
  final String imagePath;
  final String title;
  final String description;

   OnboardPage(
      {super.key,
      required this.imagePath,
      required this.title,
      required this.description});

  @override
  Widget build(BuildContext context) {
    final sW = MediaQuery.of(context).size.width;
    final sH = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      width: double.infinity,
      height: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 70),
          Expanded(
            child: Image.asset(
              imagePath,
              height: 400,
              width: sH,
              fit: BoxFit.fitHeight,
            ),
          ),
          const SizedBox(height: 25,),
          Text(
            title,
            style: styles.kTitleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Expanded(child: Text(description,style: styles.kTextLarge,textAlign: TextAlign.center,))
        ],
      ),
    );
  }
}
