 /// old one containe rnot centred

  // import 'package:air_app/presentation/constant/app_assets.dart';
  // import 'package:air_app/presentation/constant/app_colors.dart';
  // import 'package:air_app/presentation/view/explore_screens/explore_menu.dart';
  // import 'package:flutter/material.dart';
  // import '../widgets/gradient_text.dart';
  // import 'dart:io';
  // import 'package:image_picker/image_picker.dart';
  //
  // class OnboardingArtistsView extends StatefulWidget {
  //   const OnboardingArtistsView({super.key});
  //
  //   @override
  //   State<OnboardingArtistsView> createState() => _OnboardingArtistsViewState();
  // }
  //
  // class _OnboardingArtistsViewState extends State<OnboardingArtistsView> {
  //   int _currentStep = 1;
  //   final int totalSteps = 3;
  //
  //   final List<String> genres = [
  //     "Hip-Hop", "Indie", "Electronic",
  //     "Rap", "R&B & Soul", "Dance",
  //     "House", "Folk", "Experimental",
  //     "Ambient", "Techno", "Pop",
  //     "Indie", "Ambient", "Rap",
  //     "Dance & EDM", "R&B & Soul",
  //     "Rock", "Hip-Hop", "Indie",
  //     "Folk", "Ambient", "Techno",
  //   ];
  //
  //   @override
  //   Widget build(BuildContext context) {
  //     return Scaffold(
  //       body: Container(
  //         width: double.infinity,
  //         height: double.infinity,
  //         decoration: BoxDecoration(
  //           image: DecorationImage(
  //               image: AssetImage(AppImages.blurImage),
  //               fit: BoxFit.fill
  //           ),
  //         ),
  //         child: SingleChildScrollView(
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(vertical: 40),
  //             child: Column(
  //               children: [
  //                 Image.asset(AppIcons.appLogoIcon, scale: 3.6),
  //
  //                 Padding(
  //                   padding: const EdgeInsets.only(right: 12, left: 4),
  //                   child: _stepContent(),
  //                 ),
  //                 const SizedBox(height: 20),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   }
  //
  //   // STEP CONTENT FUNCTION
  //   Widget _stepContent() {
  //     switch (_currentStep) {
  //       case 1:
  //         return Center(
  //           child: Container(
  //             height: 392,
  //             width: 335,
  //             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(10),
  //               color: AppColors.backgroundColor,
  //             ),
  //             child: Column(
  //
  //               children: [
  //                 Image.asset(AppImages.musicImage, scale: 4,),
  //                 const SizedBox(height: 16),
  //                 Text(
  //                   'Welcome to AIR Artists 👋',
  //                   style: TextStyle(
  //                     fontSize: 24,
  //                     fontWeight: FontWeight.w400,
  //                     color: Color(0XFFACACAC),
  //                     fontFamily: 'Outfit-Regular',
  //                   ),
  //                 ),
  //                 const SizedBox(height: 6),
  //                 Text(
  //                   'Let’s set up your profile so fans can discover your music.',
  //                   style: TextStyle(
  //                     fontSize: 14,
  //                     fontWeight: FontWeight.w400,
  //                     color: Color(0XFFACACAC),
  //                     fontFamily: 'Outfit-Regular',
  //                   ),
  //                 ),
  //                 const SizedBox(height: 16),
  //                 GradientDotStepper(
  //                   currentStep: _currentStep,
  //                   totalSteps: totalSteps,
  //                   onTap: (step) {
  //                     setState(() {
  //                       _currentStep = step;
  //                     });
  //                   },
  //                 ),
  //                 const SizedBox(height: 20),
  //                 Padding(
  //                   padding: const EdgeInsets.only(right: 8, left: 4),
  //                   child: Row(
  //                     children: [
  //                       GradientText(
  //                         text: 'Skip for now',
  //                         style: const TextStyle(
  //                           fontWeight: FontWeight.w300,
  //                           fontSize: 16,
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                         gradient: const LinearGradient(
  //                           begin: Alignment.centerLeft,
  //                           end: Alignment.centerRight,
  //                           colors: [
  //                             Color(0XFFF0BD00),
  //                             Color(0XFFFC6240),
  //                           ],
  //                         ),
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: () {
  //                           if (_currentStep < totalSteps) {
  //                             setState(() {
  //                               _currentStep++;
  //                             });
  //                           } else {
  //                             Navigator.push(
  //                               context,
  //                               MaterialPageRoute(
  //                                 builder: (_) => const ExploreMenuView(),
  //                               ),
  //                             );
  //                           }
  //                         },
  //                         child: Container(
  //                           height: 43,
  //                           width: 140,
  //                           decoration: BoxDecoration(
  //                             borderRadius: BorderRadius.circular(100),
  //                             border: Border.all(color: const Color(0XFFFC6240)),
  //                             gradient: const LinearGradient(
  //                               colors: [
  //                                 AppColors.gradientColorD00,
  //                                 AppColors.gradientColor40,
  //                               ],
  //                             ),
  //                           ),
  //                           child: const Center(
  //                             child: Text(
  //                               'Continue 1/3',
  //                               style: TextStyle(
  //                                 color: Color(0XFF0A0A0A),
  //                                 fontSize: 16,
  //                                 fontWeight: FontWeight.w400,
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       case 2:
  //         return Center(
  //           child: Container(
  //             height: 720,
  //             width: double.infinity,
  //             padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  //
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(10),
  //               color: AppColors.backgroundColor,
  //             ),
  //             child: Center(
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children:  [
  //                   const SizedBox(height: 16),
  //                   Text(
  //                     'Welcome to AIR Artists 👋',
  //                     style: TextStyle(
  //                       fontSize: 24,
  //                       fontWeight: FontWeight.w400,
  //                       color: Color(0XFFACACAC),
  //                       fontFamily: 'Outfit-Regular',
  //                     ),
  //                   ),
  //                   const SizedBox(height: 10),
  //                   GradientDotStepper(
  //                     currentStep: _currentStep,
  //                     totalSteps: totalSteps,
  //                     onTap: (step) {
  //                       setState(() {
  //                         _currentStep = step;
  //                       });
  //                     },
  //                   ),
  //                   const SizedBox(height: 10),
  //                   Row(
  //                     children: [
  //                       const Text(
  //                         'Explore ',
  //                         style: TextStyle(
  //                           fontSize: 24,
  //                           fontWeight: FontWeight.w400,
  //                           color: Color(0XFFACACAC),
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                       ),
  //                       const Text(
  //                         ' By Mood',
  //                         style: TextStyle(
  //                           fontSize: 24,
  //                           fontWeight: FontWeight.w400,
  //                           color: Color(0XFFFFFFFF),
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                       ),
  //                       const Spacer(),
  //                       Text(
  //                         '$_currentStep/$totalSteps',
  //                         style: const TextStyle(
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w400,
  //                           color: Color(0XFF717680),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 6),
  //                   Text(
  //                     'Choose 3+ moods you like',
  //                     style: TextStyle(
  //                       fontSize: 14,
  //                       fontWeight: FontWeight.w400,
  //                       color: Color(0XFFACACAC),
  //                       fontFamily: 'Outfit-Regular'
  //                     ),
  //                   ),
  //
  //                   const SizedBox(height: 16),
  //                   Wrap(
  //                     spacing: 8,
  //                     runSpacing: 8,
  //                     children: genres.map((g) => _chip(g)).toList(),
  //                   ),
  //                   SizedBox(height: 16),
  //                   UploadTileWidget(title: 'Upload Profile Photo', subtitle: '(optional)'),
  //                   SizedBox(height: 10),
  //                   UploadTileWidget(title: 'Upload Banner', subtitle: '(optional)'),
  //                   SizedBox(height: 16,),
  //                   Row(
  //                     children: [
  //                       GradientText(
  //                         text: 'Skip for now',
  //                         style: const TextStyle(
  //                           fontWeight: FontWeight.w300,
  //                           fontSize: 16,
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                         gradient: const LinearGradient(
  //                           begin: Alignment.centerLeft,
  //                           end: Alignment.centerRight,
  //                           colors: [
  //                             Color(0XFFF0BD00),
  //                             Color(0XFFFC6240),
  //                           ],
  //                         ),
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: () {
  //                           if (_currentStep < totalSteps) {
  //                             setState(() {
  //                               _currentStep++;
  //                             });
  //                           } else {
  //                             Navigator.push(
  //                               context,
  //                               MaterialPageRoute(
  //                                 builder: (_) => const ExploreMenuView(),
  //                               ),
  //                             );
  //                           }
  //                         },
  //                         child: Container(
  //                           height: 43,
  //                           width: 140,
  //                           decoration: BoxDecoration(
  //                             borderRadius: BorderRadius.circular(100),
  //                             border: Border.all(color: const Color(0XFFFC6240)),
  //                             gradient: const LinearGradient(
  //                               colors: [
  //                                 AppColors.gradientColorD00,
  //                                 AppColors.gradientColor40,
  //                               ],
  //                             ),
  //                           ),
  //                           child:  Center(
  //                             child: Text(
  //                               'Continue 2/3',
  //                               style: TextStyle(
  //                                 color: Color(0XFF0A0A0A),
  //                                 fontSize: 16,
  //                                 fontWeight: FontWeight.w400,
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         );
  //       case 3:
  //         return Center(
  //           child: Container(
  //             height: 710,
  //             width: double.infinity,
  //             padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  //
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(10),
  //               color: AppColors.backgroundColor,
  //             ),
  //             child: Center(
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children:  [
  //                   const SizedBox(height: 16),
  //                   Text(
  //                     'Welcome to AIR Artists 👋',
  //                     style: TextStyle(
  //                       fontSize: 24,
  //                       fontWeight: FontWeight.w400,
  //                       color: Color(0XFFACACAC),
  //                       fontFamily: 'Outfit-Regular',
  //                     ),
  //                   ),
  //                   const SizedBox(height: 10),
  //                   GradientDotStepper(
  //                     currentStep: _currentStep,
  //                     totalSteps: totalSteps,
  //                     onTap: (step) {
  //                       setState(() {
  //                         _currentStep = step;
  //                       });
  //                     },
  //                   ),
  //                   const SizedBox(height: 10),
  //                   Image.asset(AppImages.tempAudioListenBox, scale: 4,),
  //                   const SizedBox(height: 10),
  //                   Text(
  //                     'Track Title',
  //                     style: TextStyle(
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w400,
  //                         color: Color(0XFFCECECE),
  //                         fontFamily: 'Outfit-Regular'
  //                     ),
  //                   ),
  //                   const SizedBox(height: 10),
  //                   Container(
  //                     height: 50,
  //                     width: 300,
  //                     decoration: BoxDecoration(
  //                       borderRadius: BorderRadius.circular(10),
  //                       color: Color(0XFF161616),
  //                       border: Border.all(color: Color(0XFF686868))
  //                     ),
  //                     child: Center(
  //                       child: Padding(
  //                         padding: const EdgeInsets.only(left: 20),
  //                         child: Align(
  //                           alignment: Alignment.centerLeft,
  //                           child: Text(
  //                             'Lorem Ipsum is simply dummy text ',
  //                           style: TextStyle(
  //                             fontSize: 14,
  //                             fontWeight: FontWeight.w300,
  //                             fontFamily: 'Outfit-Regular',
  //                             color: Color(0XFFCECECE)
  //                           ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                   const SizedBox(height: 10),
  //                   Row(
  //                     children: [
  //                       const Text(
  //                         'Select ',
  //                         style: TextStyle(
  //                           fontSize: 24,
  //                           fontWeight: FontWeight.w400,
  //                           color: Color(0XFFACACAC),
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                       ),
  //                       const Text(
  //                         ' Track Genre',
  //                         style: TextStyle(
  //                           fontSize: 24,
  //                           fontWeight: FontWeight.w400,
  //                           color: Color(0XFFFFFFFF),
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                       ),
  //                       const Spacer(),
  //                       Text(
  //                         '$_currentStep/$totalSteps',
  //                         style: const TextStyle(
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w400,
  //                           color: Color(0XFF717680),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 6),
  //                   Text(
  //                     'Choose 3+ moods you like',
  //                     style: TextStyle(
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w400,
  //                         color: Color(0XFFACACAC),
  //                         fontFamily: 'Outfit-Regular'
  //                     ),
  //                   ),
  //
  //                   const SizedBox(height: 16),
  //                   Wrap(
  //                     spacing: 8,
  //                     runSpacing: 8,
  //                     children: genres.map((g) => _chip(g)).toList(),
  //                   ),
  //                   SizedBox(height: 16),
  //
  //                   Row(
  //                     children: [
  //                       GradientText(
  //                         text: 'Skip for now',
  //                         style: const TextStyle(
  //                           fontWeight: FontWeight.w300,
  //                           fontSize: 16,
  //                           fontFamily: 'Outfit-Regular',
  //                         ),
  //                         gradient: const LinearGradient(
  //                           begin: Alignment.centerLeft,
  //                           end: Alignment.centerRight,
  //                           colors: [
  //                             Color(0XFFF0BD00),
  //                             Color(0XFFFC6240),
  //                           ],
  //                         ),
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: () {
  //                           if (_currentStep < totalSteps) {
  //                             setState(() {
  //                               _currentStep++;
  //                             });
  //                           } else {
  //                             Navigator.push(
  //                               context,
  //                               MaterialPageRoute(
  //                                 builder: (_) => const ExploreMenuView(),
  //                               ),
  //                             );
  //                           }
  //                         },
  //                         child: Container(
  //                           height: 43,
  //                           width: 140,
  //                           decoration: BoxDecoration(
  //                             borderRadius: BorderRadius.circular(100),
  //                             border: Border.all(color: const Color(0XFFFC6240)),
  //                             gradient: const LinearGradient(
  //                               colors: [
  //                                 AppColors.gradientColorD00,
  //                                 AppColors.gradientColor40,
  //                               ],
  //                             ),
  //                           ),
  //                           child:  Center(
  //                             child: Text(
  //                               'Continue 2/3',
  //                               style: TextStyle(
  //                                 color: Color(0XFF0A0A0A),
  //                                 fontSize: 16,
  //                                 fontWeight: FontWeight.w400,
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         );
  //       default:
  //         return Container();
  //     }
  //   }
  //
  //   // CHIP WIDGET
  //   Widget _chip(String title) {
  //     return Container(
  //       padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
  //       decoration: BoxDecoration(
  //         color: const Color(0XFF161616),
  //         borderRadius: BorderRadius.circular(30),
  //         border: Border.all(color: const Color(0XFF403E3E)),
  //       ),
  //       child: Text(
  //         title,
  //         style: const TextStyle(
  //           color: Color(0XFFCECECE),
  //           fontSize: 14,
  //           fontWeight: FontWeight.w500,
  //           fontFamily: 'Outfit-Regular',
  //         ),
  //       ),
  //     );
  //   }
  // }

  // ==========================
  // STEP INDICATOR
  // ==========================


 /// new centered container
 import 'package:air_app/presentation/constant/app_assets.dart';
 import 'package:air_app/presentation/constant/app_colors.dart';
 import 'package:air_app/presentation/view/explore_screens/explore_menu.dart';
 import 'package:flutter/material.dart';
 import '../widgets/gradient_text.dart';
 import 'dart:io';
 import 'package:image_picker/image_picker.dart';

 class OnboardingArtistsView extends StatefulWidget {
   const OnboardingArtistsView({super.key});

   @override
   State<OnboardingArtistsView> createState() => _OnboardingArtistsViewState();
 }

 class _OnboardingArtistsViewState extends State<OnboardingArtistsView> {
   int _currentStep = 1;
   final int totalSteps = 3;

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

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       body: Container(
         width: double.infinity,
         height: double.infinity,
         decoration: BoxDecoration(
           image: DecorationImage(
             image: AssetImage(AppImages.blurImage),
             fit: BoxFit.fill,
           ),
         ),
         child: SingleChildScrollView(
           child: Padding(
             padding: const EdgeInsets.symmetric(vertical: 40),
             child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Image.asset(AppIcons.appLogoIcon, scale: 3.6),
                 const SizedBox(height: 20),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                   child: _stepContent(),
                 ),
               ],
             ),
           ),
         ),
       ),
     );
   }

   // STEP CONTENT FUNCTION
   Widget _stepContent() {
     switch (_currentStep) {
       case 1:
         return Center(
           child: Container(
             width: 335,
             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(10),
               color: AppColors.backgroundColor,
             ),
             child: Column(
               // mainAxisSize: MainAxisSize.min,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Image.asset(AppImages.musicImage, scale: 4),
                 const SizedBox(height: 16),
                 const Text(
                   'Welcome to AIR Artists 👋',
                   textAlign: TextAlign.center,
                   style: TextStyle(
                     fontSize: 24,
                     fontWeight: FontWeight.w400,
                     color: Color(0XFFACACAC),
                     fontFamily: 'Outfit-Regular',
                   ),
                 ),
                 const SizedBox(height: 6),
                 const Text(
                   'Let’s set up your profile so fans can discover your music.',
                   style: TextStyle(
                     fontSize: 14,
                     fontWeight: FontWeight.w400,
                     color: Color(0XFFACACAC),
                     fontFamily: 'Outfit-Regular',
                   ),
                 ),
                 const SizedBox(height: 16),
                 GradientDotStepper(
                   currentStep: _currentStep,
                   totalSteps: totalSteps,
                   onTap: (step) {
                     setState(() {
                       _currentStep = step;
                     });
                   },
                 ),
                 const SizedBox(height: 20),
                 _continueButton("Continue 1/3"),
               ],
             ),
           ),
         );

       case 2:
         return Center(
           child: SingleChildScrollView(
             child: Container(
               width: 335,
               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(10),
                 color: AppColors.backgroundColor,
               ),
               child: Column(
                 mainAxisSize: MainAxisSize.min,
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [

                   const Text(
                     'Welcome to AIR Artists 👋',
                     textAlign: TextAlign.center,
                     style: TextStyle(
                       fontSize: 24,
                       fontWeight: FontWeight.w400,
                       color: Color(0XFFFFFFFF),
                       fontFamily: 'Outfit-Regular',
                     ),
                   ),
                   const SizedBox(height: 16),
                   GradientDotStepper(
                     currentStep: _currentStep,
                     totalSteps: totalSteps,
                     onTap: (step) {
                       setState(() {
                         _currentStep = step;
                       });
                     },
                   ),
                   const SizedBox(height: 16),
                   Row(
                     children: [
                       const Text(
                         'Explore',
                         style: TextStyle(
                           fontSize: 24,
                           fontWeight: FontWeight.w400,
                           color: Color(0XFFACACAC),
                           fontFamily: 'Outfit-Regular',
                         ),
                       ),
                       const Text(
                         ' By Mood',
                         style: TextStyle(
                           fontSize: 24,
                           fontWeight: FontWeight.w400,
                           color: Color(0XFFFFFFFF),
                           fontFamily: 'Outfit-Regular',
                         ),
                       ),
                       Spacer(),
                       const Text(
                         '2/3',
                         style: TextStyle(
                           fontSize: 14,
                           fontWeight: FontWeight.w400,
                           color: Color(0XFF717680),
                           fontFamily: 'Outfit-Regular',
                         ),
                       ),
                     ],
                   ),
                   const Text(
                     'Choose 3+ moods you like',
                     style: TextStyle(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: Color(0XFFACACAC),
                       fontFamily: 'Outfit-Regular',
                     ),
                   ),
                   const SizedBox(height: 16),
                   Wrap(
                     spacing: 8,
                     runSpacing: 8,
                     children: genres.map((g) => _chip(g)).toList(),
                   ),
                   const SizedBox(height: 16),
                   UploadTileWidget(title: 'Upload Profile Photo', subtitle: '(optional)'),
                   const SizedBox(height: 10),
                   UploadTileWidget(title: 'Upload Banner', subtitle: '(optional)'),
                   const SizedBox(height: 16),
                   _continueButton("Continue 2/3"),
                 ],
               ),
             ),
           ),
         );

       case 3:
         return Center(
           child: SingleChildScrollView(
             child: Container(
               width: 335,
               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(10),
                 color: AppColors.backgroundColor,
               ),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   const Text(
                     'Welcome to AIR Artists 👋',
                     textAlign: TextAlign.center,
                     style: TextStyle(
                       fontSize: 24,
                       fontWeight: FontWeight.w400,
                       color: Color(0XFFFFFFFF),
                       fontFamily: 'Outfit-Regular',
                     ),
                   ),
                   const SizedBox(height: 16),
                   GradientDotStepper(
                     currentStep: _currentStep,
                     totalSteps: totalSteps,
                     onTap: (step) {
                       setState(() {
                         _currentStep = step;
                       });
                     },
                   ),
                   const SizedBox(height: 16),
                   Image.asset(AppImages.tempAudioListenBox, scale: 4),
                   const SizedBox(height: 10),
                   const Text(
                     'Track Title',
                     style: TextStyle(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: Color(0XFFCECECE),
                       fontFamily: 'Outfit-Regular',
                     ),
                   ),
                   const SizedBox(height: 10),
                   Container(
                     height: 50,
                     width: double.infinity,
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(10),
                       color: const Color(0XFF161616),
                       border: Border.all(color: const Color(0XFF686868)),
                     ),
                     padding: const EdgeInsets.only(left: 16),
                     alignment: Alignment.centerLeft,
                     child: const Text(
                       'Lorem Ipsum is simply dummy text',
                       style: TextStyle(
                         fontSize: 14,
                         fontWeight: FontWeight.w300,
                         color: Color(0XFFCECECE),
                         fontFamily: 'Outfit-Regular',
                       ),
                     ),
                   ),
                   const SizedBox(height: 16),
                   Row(
                     children: [
                       const Text(
                         'Select',
                         style: TextStyle(
                           fontSize: 24,
                           fontWeight: FontWeight.w400,
                           color: Color(0XFFACACAC),
                           fontFamily: 'Outfit-Regular',
                         ),
                       ),
                       const Text(
                         ' Track Genre',
                         style: TextStyle(
                           fontSize: 24,
                           fontWeight: FontWeight.w400,
                           color: Color(0XFFFFFFFF),
                           fontFamily: 'Outfit-Regular',
                         ),
                       ),
                       Spacer(),
                       const Text(
                         '3/3',
                         style: TextStyle(
                           fontSize: 14,
                           fontWeight: FontWeight.w400,
                           color: Color(0XFF717680),
                           fontFamily: 'Outfit-Regular',
                         ),
                       ),
                     ],
                   ),
                   const Text(
                     'Choose 3+ moods you like',
                     style: TextStyle(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: Color(0XFFACACAC),
                       fontFamily: 'Outfit-Regular',
                     ),
                   ),

                   const SizedBox(height: 16),
                   Wrap(
                     spacing: 8,
                     runSpacing: 8,
                     children: genres.map((g) => _chip(g)).toList(),
                   ),
                   const SizedBox(height: 16),
                   _continueButton("Start listening"),
                 ],
               ),
             ),
           ),
         );

       default:
         return Container();
     }
   }

   // CONTINUE BUTTON WIDGET
   Widget _continueButton(String text) {
     return Row(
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
               Color(0XFFF0BD00),
               Color(0XFFFC6240),
             ],
           ),
         ),
         const Spacer(),
         GestureDetector(
           onTap: () {
             if (_currentStep < totalSteps) {
               setState(() {
                 _currentStep++;
               });
             } else {
               Navigator.push(
                 context,
                 MaterialPageRoute(
                   builder: (_) => const ExploreMenuView(),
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
                 text,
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
     );
   }

   // CHIP WIDGET
   Widget _chip(String title) {
     return Container(
       padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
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
           fontFamily: 'Outfit-Regular',
         ),
       ),
     );
   }
 }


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
 // UPLOAD TILE WIDGET
 class UploadTileWidget extends StatefulWidget {
   final String title;
   final String subtitle;

   const UploadTileWidget({super.key, required this.title, required this.subtitle});

   @override
   State<UploadTileWidget> createState() => _UploadTileWidgetState();
 }

 class _UploadTileWidgetState extends State<UploadTileWidget> {
   File? _image;
   final ImagePicker _picker = ImagePicker();

   Future<void> _pickImage() async {
     showModalBottomSheet(
       context: context,
       builder: (_) => SafeArea(
         child: Wrap(
           children: [
             ListTile(
               leading: const Icon(Icons.photo_library),
               title: const Text('Gallery'),
               onTap: () async {
                 Navigator.pop(context);
                 final XFile? pickedFile =
                 await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
                 if (pickedFile != null) {
                   setState(() => _image = File(pickedFile.path));
                 }
               },
             ),
             ListTile(
               leading: const Icon(Icons.camera_alt),
               title: const Text('Camera'),
               onTap: () async {
                 Navigator.pop(context);
                 final XFile? pickedFile =
                 await _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
                 if (pickedFile != null) {
                   setState(() => _image = File(pickedFile.path));
                 }
               },
             ),
           ],
         ),
       ),
     );
   }

   @override
   Widget build(BuildContext context) {
     return GestureDetector(
       onTap: _pickImage,
       child: Container(
         width: 300,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(12),
           border: Border.all(color: const Color(0XFF686868)),
         ),
         child: ListTile(
           leading: _image == null ? Image.asset(AppImages.whiteImageImg, scale: 4) : null,
           title: Text(
             widget.title,
             style: const TextStyle(
               color: Color(0XFFFAFAFA),
               fontSize: 14,
               fontWeight: FontWeight.w300,
               fontFamily: 'Outfit-Regular',
             ),
           ),
           subtitle: _image == null
               ? Text(
             widget.subtitle,
             style: const TextStyle(
               color: Color(0XFF535862),
               fontSize: 12,
               fontWeight: FontWeight.w300,
               fontFamily: 'Outfit-Regular',
             ),
           )
               : null,
           trailing: _image != null
               ? Row(
             mainAxisSize: MainAxisSize.min,
             children: [
               Image.file(_image!, width: 50, height: 50, fit: BoxFit.cover),
               const SizedBox(width: 8),
               GestureDetector(
                 onTap: () => setState(() => _image = null),
                 child: const Icon(Icons.delete, color: Colors.red),
               ),
             ],
           )
               : null,
         ),
       ),
     );
   }
 }



