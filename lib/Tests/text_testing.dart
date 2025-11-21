import 'package:flutter/material.dart';

import '../Constants/app_text.dart';

class TextTesting extends StatelessWidget {
  final styles = AppTextStyle();

  TextTesting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                "KTitleLarge",
                style: styles.kTitleLarge,
              ),
              const SizedBox(height: 20),
              Text(
                'KTitleMedium',
                style: styles.kTitleMedium,
              ),
              const SizedBox(height: 20),
              Text(
                'KTitleSmall',
                style: styles.kTitleSmall,
              ),
              const SizedBox(height: 20),
              Text(
                'KTextLarge',
                style: styles.kTextLarge,
              ),
              const SizedBox(height: 20),
              Text(
                'KTextMedium',
                style: styles.kTextMedium,
              ),
              const SizedBox(height: 20),
              Text(
                'KTextSmall',
                style: styles.kTextGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
