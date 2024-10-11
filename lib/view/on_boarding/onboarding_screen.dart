
import 'package:carbar/view/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../utills/components.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  bool _isLastPage = false;





  void _onGetStarted() {
  }

  void _onLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<OnBoardingItem> _onBoardingItems = [
      OnBoardingItem(
        imagePath: "assets/image/Onbording 1.png",
        title: "${AppLocalizations.of(context)!.discoverIncredible}\n ${AppLocalizations.of(context)!.experiencesWorldwide}",
      ),
      OnBoardingItem(
        imagePath: "assets/image/Onbording 2 (1).png",
        title: "${AppLocalizations.of(context)!.letsStartPlanning} \n ${AppLocalizations.of(context)!.letsStartPlanning}",
      ),
      OnBoardingItem(
        imagePath: "assets/image/Onbording 3.png",
        title: "${AppLocalizations.of(context)!.chooseYourExperiences} \n ${AppLocalizations.of(context)!.letsStartPlanning}",
      ),
      OnBoardingItem(
          imagePath: "assets/image/Onbording 4.png",
          title: "${AppLocalizations.of(context)!.chooseYourExperiences}\n"
              "${AppLocalizations.of(context)!.chooseYourExperiences}"
      ),
    ];
    void _onPageChanged(int index) {
      setState(() {
        _isLastPage = index == _onBoardingItems.length - 1;
      });
    }
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _onBoardingItems.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              final item = _onBoardingItems[index];
              return Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(item.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.only(bottom: 220,left: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.6),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    item.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SmoothPageIndicator(
                controller: _pageController,
                count: _onBoardingItems.length,
                effect: const SlideEffect(
                  spacing: 8.0,
                  radius: 8.0,
                  dotWidth: 12.0,
                  dotHeight: 12.0,
                  paintStyle: PaintingStyle.fill,
                  dotColor: Colors.white,
                  activeDotColor: Color(0xFFAB7F3B),
                ),
              ),
              const SizedBox(height: 40),
              if (_isLastPage)
                CustomButton(
                    onPressed: (){
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    title:AppLocalizations.of(context)!.getStarted
                ),

              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppLocalizations.of(context)!.alreadyHaveAnAccount,
                    style: TextStyle(color: Colors.white,fontSize: 18),
                  ),
                  TextButton(
                    onPressed: _onLogin,
                    child:  Text(
                      AppLocalizations.of(context)!.login,
                      style: TextStyle(
                        color: Color(0xFFAB7F3B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class OnBoardingItem {
  final String imagePath;
  final String title;

  OnBoardingItem({
    required this.imagePath,
    required this.title,
  });
}