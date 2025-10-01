import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mohamed_obaya_lab1/presentation/common_widgets/primary_button.dart';
import 'package:mohamed_obaya_lab1/presentation/resources/app_icons.dart';
import 'package:mohamed_obaya_lab1/presentation/resources/app_style.dart';

import '../resources/app_color.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "headline": "Listen Anywhere",
      "paragraph": "Favorite tunes follow, anytime, anywhere. Worry-free offline playback for your journey.",
      "icon": AppIcons.page1,
    },
    {
      "headline": "Playback",
      "paragraph": "Pristine sound quality for absolute clarity in audio playback.",
      "icon": AppIcons.page2,
    },
    {
      "headline": "Music For You",
      "paragraph": "Curated weekly playlists tailored to your music listening history.",
      "icon": AppIcons.page3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final data = onboardingData[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(data["icon"]!, height: 200),
                        SizedBox(height: 60),
                        Text(data["headline"]!, style: AppStyle.headline),
                        SizedBox(height: 10),
                        Text(
                          data["paragraph"]!,
                          textAlign: TextAlign.center,
                          style: AppStyle.text,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                    (index) => Container(
                  margin: EdgeInsets.all(4),
                  width: _currentPage == index ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? AppColor.primary : Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            // Continue / Next button
            PrimaryButton(
              label: _currentPage == onboardingData.length - 1 ? "Get Started" : "Continue",
              onPressed: () {
                if (_currentPage == onboardingData.length - 1) {
                  _finishOnboarding();
                } else {
                  _pageController.nextPage(
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  void _finishOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Scaffold(body: Center(child: Text("Home Page")))),
    );
  }
}
