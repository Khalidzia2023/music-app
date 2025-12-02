import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/onBoarding_screens/onboarding_artists.dart';
import 'package:air_app/presentation/view/widgets/gradient_text.dart';
import 'package:flutter/material.dart';

class OnBoardingContinueView extends StatefulWidget {
  const OnBoardingContinueView({super.key});

  @override
  State<OnBoardingContinueView> createState() => _OnBoardingContinueViewState();
}

class _OnBoardingContinueViewState extends State<OnBoardingContinueView> {
  final List<String> genres = [
    "Hip-Hop", "Indie", "Electronic",
    "Rap", "R&B & Soul", "Dance",
    "House", "Folk", "Experimental",
    "Ambient", "Techno", "Pop",
    "Indie", "Ambient", "Rap",
    "Dance & EDM", "R&B & Soul",
    "Rock", "Hip-Hop", "Indie",
    "Folk", "Ambient", "Techno",
  ];

  int _currentStep = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Image.asset(AppIcons.appLogoIcon, scale: 4),
            const SizedBox(height: 16),

            Container(
              height: 670,
              width: 335,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.backgroundColor,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Text(
                        'Welcome, tOPlisTEner!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          fontFamily: 'Outfit-Regular'
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Text(
                        'Let\'s personalize your music experience and\nstart earning tokens while you listen',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFACACAC),
                        ),
                      ),
                    ),
                    SizedBox(height: 22),

                    // STEP INDICATOR
                    GradientDotStepper(
                      currentStep: _currentStep,
                      totalSteps: 3,
                      onTap: (step) {
                        setState(() {
                          _currentStep = step;
                        });
                      },
                    ),
                    SizedBox(height: 16),

                    // HEADER
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Row(
                        children: [
                          Text(
                            'Explore',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFFACACAC),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                          Text(
                            ' By Mood',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFFFFFFFF),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                          Spacer(),
                          Text(
                            '$_currentStep/3',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF717680),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Text(
                        'Choose 3+ moods you like',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFACACAC),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    // MOODS WRAP
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: genres.map((g) => _chip(g)).toList(),
                    ),
                    SizedBox(height: 22),

                    Padding(
                      padding: const EdgeInsets.only(right: 8, left: 4),
                      child: Row(
                        children: [
                          GradientText(
                            text: 'Skip for now',
                            style: const TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 16,
                              fontFamily: 'Outfit-Regular',
                            ),
                            gradient: const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0XFFFC6240),
                                Color(0XFFF0BD00),
                              ],
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                                // Navigate to your main listener view
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const OnBoardingView(),
                                  ),
                                );

                            },
                            child: Container(
                              height: 43,
                              width: 140,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(color: const Color(0XFFFC6240)),
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.gradientColorD00,
                                    AppColors.gradientColor40,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Text('Continue ',
                                  style: const TextStyle(
                                    color: Color(0XFF0A0A0A),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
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
          ],
        ),
      ),
    );
  }

  Widget _chip(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0XFF161616),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0XFF403E3E)),
      ),
      child: Text(
        title,
        style: const TextStyle(
            color: Color(0XFFCECECE),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: 'Outfit-Regular'
        ),
      ),
    );
  }
}
///





class GradientDotStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Function(int) onTap;

  const GradientDotStepper({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12, left: 4),
      child: Row(
        children: List.generate(totalSteps * 2 - 1, (index) {
          // DOTS BETWEEN STEPS
          if (index.isOdd) {
            int leftStep = (index ~/ 2) + 1;
            bool isActiveDot = leftStep < currentStep;

            return Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(12, (i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isActiveDot
                            ? Colors.orange.withOpacity(0.7)
                            : Colors.grey.shade600,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                }),
              ),
            );
          }

          // STEP CIRCLE
          int stepNumber = (index ~/ 2) + 1;
          bool isCompleted = stepNumber < currentStep;
          bool isActive = stepNumber == currentStep;

          return GestureDetector(
            onTap: () => onTap(stepNumber),
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isActive
                    ? const LinearGradient(
                  colors: [
                    Color(0xFFFFB36B),
                    Color(0xFFFF6A00),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : null,
                color: isCompleted
                    ? Colors.orange
                    : isActive
                    ? null
                    : Colors.black,
                border: isActive || isCompleted
                    ? null
                    : Border.all(
                  color: Colors.grey.shade500,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  "$stepNumber",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}


///
class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final List<String> genres = [
    "Hip-Hop", "Indie", "Electronic",
    "Rap", "R&B & Soul", "Dance",
    "House", "Folk", "Experimental",
    "Ambient", "Techno", "Pop",
    "Indie", "Ambient", "Rap",
    "Dance & EDM", "R&B & Soul",
    "Rock", "Hip-Hop", "Indie",
    "Folk", "Ambient", "Techno",
  ];

  int _currentStep = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Image.asset(AppIcons.appLogoIcon, scale: 4),
            const SizedBox(height: 16),

            Container(
              height: 670,
              width: 335,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.backgroundColor,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Text(
                        'Welcome, tOPlisTEner!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Text(
                        'Let\'s personalize your music experience and\nstart earning tokens while you listen',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFACACAC),
                        ),
                      ),
                    ),
                    SizedBox(height: 22),

                    // STEP INDICATOR
                    GradientDotStepper(
                      currentStep: _currentStep,
                      totalSteps: 3,
                      onTap: (step) {
                        setState(() {
                          _currentStep = step;
                        });
                      },
                    ),
                    SizedBox(height: 16),

                    // HEADER
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Row(
                        children: [
                          Text(
                            'Explore',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFFACACAC),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                          Text(
                            ' By Mood',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFFFFFFFF),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                          Spacer(),
                          Text(
                            '$_currentStep/3',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF717680),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 12, left: 4),
                      child: Text(
                        'Choose 3+ moods you like',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFACACAC),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    // MOODS WRAP
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: genres.map((g) => _chip(g)).toList(),
                    ),
                    SizedBox(height: 22),

                    Padding(
                      padding: const EdgeInsets.only(right: 8, left: 4),
                      child: Row(
                        children: [
                          GradientText(
                            text: 'Skip for now',
                            style: const TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 16,
                              fontFamily: 'Outfit-Regular',
                            ),
                            gradient: const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0XFFFC6240),
                                Color(0XFFF0BD00),
                              ],
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              if (_currentStep < 3) {
                                setState(() {
                                  _currentStep++;
                                });
                              } else {
                                // Navigate to your main listener view
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const OnboardingArtistsView(),
                                  ),
                                );
                              }
                            },
                            child: Container(
                              height: 43,
                              width: 140,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(color: const Color(0XFFFC6240)),
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.gradientColorD00,
                                    AppColors.gradientColor40,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  _currentStep < 3
                                      ? 'Continue $_currentStep/3'
                                      : 'Start Listening',
                                  style: const TextStyle(
                                    color: Color(0XFF0A0A0A),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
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
          ],
        ),
      ),
    );
  }

  Widget _chip(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0XFF161616),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0XFF403E3E)),
      ),
      child: Text(
        title,
        style: const TextStyle(
            color: Color(0XFFCECECE),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: 'Outfit-Regular'
        ),
      ),
    );
  }
}