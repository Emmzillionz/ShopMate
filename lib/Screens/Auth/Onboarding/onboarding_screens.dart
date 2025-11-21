import 'package:appmate/Components/onboard_page.dart';
import 'package:appmate/Screens/Auth/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../Components/my_elevated_button.dart';
import '../../../Constants/app_colors.dart';
import '../../../Models/onboarding_model.dart';
import '../../Home/home.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final color = AppColors();
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Consumer<OnboardModel>(
                  builder: (context, value, child) {
                    return PageView.builder(
                      controller: _pageController,
                      scrollDirection: Axis.horizontal,
                      itemCount: value.totalPages,
                      onPageChanged: (index) {
                        context.read<OnboardModel>().updatePageIndex(index);
                      },
                      itemBuilder: (context, index) {
                        return OnboardPage(
                            imagePath: value.onboardItems[index][0],
                            title: value.onboardItems[index][1],
                            description: value.onboardItems[index][2]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          Positioned(
            child: Align(
              alignment: const Alignment(0, 0.6),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                axisDirection: Axis.horizontal,
                effect: ExpandingDotsEffect(
                  activeDotColor: color.kPrimaryColor,
                  dotHeight: 20,
                  dotWidth: 20,
                  dotColor: color.kSecondaryColor,
                ),
              ),
            ),
          ),
          Positioned(
            child: Align(
              alignment: const Alignment(0, 0.85),
              child: Consumer<OnboardModel>(
                builder: (context, provider, child) {
                  bool isLastPage =
                      provider.currentPageIndex == provider.totalPages - 1;
                  // index of last page
                  return MyElevatedButton(
                      text: isLastPage ? "Get Started" : "Next",
                      onTap: () {
                        if (isLastPage) {
                          // Navigate to home or login
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Login(),
                              ),);
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        }
                      });
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}

