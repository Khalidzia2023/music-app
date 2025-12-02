// import 'package:air_app/presentation/constant/app_assets.dart';
// import 'package:air_app/presentation/constant/app_colors.dart';
// import 'package:flutter/material.dart';
//
// import '../onBoarding_screens/onboarding_artists.dart';
//
// class CustomAuthTabs extends StatefulWidget {
//   const CustomAuthTabs({super.key});
//
//   @override
//   State<CustomAuthTabs> createState() => _CustomAuthTabsState();
// }
//
// class _CustomAuthTabsState extends State<CustomAuthTabs> {
//
//   int _currentStep = 1;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primaryColor0A,
//       body: DefaultTabController(
//         length: 2,
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const SizedBox(height: 40),
//
//               Image.asset(AppIcons.appLogoIcon, scale: 4,),
//               // TAB BAR
//               const SizedBox(height: 16),
//
//               Container(
//                 height: 680,
//                 width: 335,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   color: AppColors.backgroundColor
//                   // color: Colors.grey
//                 ),
//                 child: Column(
//                   children: [
//                     Container(
//                       alignment: Alignment.topCenter,
//                       margin: EdgeInsets.symmetric(vertical: 20),
//                       child: TabBar(
//                         padding: EdgeInsets.zero,
//                         dividerColor: Colors.transparent,
//                         indicatorPadding: EdgeInsets.zero,
//
//                         // REMOVE DEFAULT INDICATOR
//                         indicatorColor: Colors.red,
//
//                         // Custom indicator widget
//                         indicator:  _CustomIndicator(),
//
//                         labelPadding: const EdgeInsets.symmetric(horizontal: 40),
//
//                         // TEXT STYLE FOR SELECTED TAB
//                         labelStyle: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//
//                         // TEXT STYLE FOR UNSELECTED TAB
//                         unselectedLabelStyle: const TextStyle(
//                           fontSize: 18,
//                           color: Colors.grey,
//                         ),
//
//                         // UNSELECTED TAB COLOR
//                         unselectedLabelColor: Colors.grey,
//
//                         // Custom widget for gradient text
//                         tabs:  [
//                           _GradientLabel("Sign Up"), // selected will show gradient
//                           _GradientLabel("Log In"),
//                         ],
//                       ),
//                     ),
//
//
//                     // Content
//                     Expanded(
//                       child: TabBarView(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text('Choose your role', style: TextStyle(
//                                   color: Colors.white, fontSize: 14, fontWeight: FontWeight.w400
//                                 ),),
//                                 Text('You can always switch or add an Artist account later', style: TextStyle(
//                                   color: AppColors.greyColor68, fontSize: 12, fontWeight: FontWeight.w400
//                                 ),),
//                                 SizedBox(height: 16),
//                                 // contaienrs
//                                 Row(
//                                   spacing: 16,
//                                   children: [
//                                     // listener
//                                     Container(
//                                       height: 146,
//                                       width: 141,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(16),
//                                         // border: Border.all(color: AppColors.gradientColor40, width: 2),
//                                         gradient: LinearGradient(
//                                             begin: Alignment.topCenter,
//                                             end: Alignment.bottomCenter,
//                                             colors: [
//                                               AppColors.gradientColor2C,
//                                           AppColors.primaryColor0A,
//                                           AppColors.primaryColor0A,
//                                           AppColors.primaryColor0A,
//
//                                         ]),
//                                         border: GradientBoxBorder(
//                                         width: 2,
//                                         gradient: LinearGradient(
//                                           begin: Alignment.centerLeft,
//                                           end: Alignment.centerRight,
//                                           colors: [
//                                             Color(0XFFF0BD00),
//                                             Color(0XFFFC6240),
//
//                                           ],
//                                         ),
//                                       ),
//                                       ),
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(16),
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Image.asset(AppIcons.listenerIcon, scale: 4,),
//                                             SizedBox(height: 20,),
//                                             Text('I\'m a listener', style: TextStyle(
//                                               color: Colors.white, fontSize: 14, fontWeight: FontWeight.w300,
//                                               fontFamily: 'Outfit-Regular'
//                                             ),),
//                                             SizedBox(height: 8,),
//                                             Text('Discover music and earn tokens', style: TextStyle(
//                                               color: Color(0XFF535862),
//                                                 fontSize: 12, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     // artist
//                                     Container(
//                                       height: 146,
//                                       width: 141,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(16),
//                                         border: Border.all(color: AppColors.greyColor68, width: 2)
//
//                                       ),
//
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(16),
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Image.asset(AppIcons.artistIcon, scale: 4,),
//                                             SizedBox(height: 20),
//                                             Text('I\'m a artist', style: TextStyle(
//                                               color: Colors.white,
//                                                 fontSize: 14, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                             SizedBox(height: 8,),
//                                             Text('Share your music\nand grow', style: TextStyle(
//                                               color: Color(0XFF535862),
//                                                 fontSize: 12, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//
//                                   ],
//                                 ),
//                                 // SizedBox(height: 16),
//                                 //
//                                 // // STEP INDICATOR
//                                 // GradientDotStepper(
//                                 //   currentStep: _currentStep,
//                                 //   totalSteps: 3,
//                                 //   onTap: (step) {
//                                 //     setState(() {
//                                 //       _currentStep = step;
//                                 //     });
//                                 //   },
//                                 // ),
//                                 // SizedBox(height: 16),
//                                 // // listTiles view
//                                 // SizedBox(height: 20),
//                                 // Text('Connect wallet', style: TextStyle(
//                                 //     color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
//                                 // ),),
//                                 // SizedBox(height: 12),
//                                 // Container(
//                                 //   decoration: BoxDecoration(
//                                 //     borderRadius: BorderRadius.circular(8),
//                                 //     border: Border.all(color: Color(0XFF686868)),
//                                 //     boxShadow: [
//                                 //       BoxShadow(
//                                 //         offset: Offset(0, 1),
//                                 //           color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                 //         blurRadius: 2
//                                 //
//                                 //       )
//                                 //     ]
//                                 //   ),
//                                 //   child: ListTile(
//                                 //     contentPadding: EdgeInsetsGeometry.zero,
//                                 //     dense: true,
//                                 //     leading: Image.asset(AppIcons.walletIcon),
//                                 //     title:  Text('wallet connect', style: TextStyle(
//                                 //         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                 //     ),),
//                                 //   ),
//                                 // ),
//                                 // SizedBox(height: 8,),
//                                 // Container(
//                                 //   decoration: BoxDecoration(
//                                 //     borderRadius: BorderRadius.circular(8),
//                                 //     border: Border.all(color: Color(0XFF686868)),
//                                 //     boxShadow: [
//                                 //       BoxShadow(
//                                 //         offset: Offset(0, 1),
//                                 //           color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                 //         blurRadius: 2
//                                 //
//                                 //       )
//                                 //     ]
//                                 //   ),
//                                 //   child: ListTile(
//                                 //     contentPadding: EdgeInsetsGeometry.zero,
//                                 //     dense: true,
//                                 //     leading: Image.asset(AppIcons.walletIcon),
//                                 //     title:  Text('trust wallet', style: TextStyle(
//                                 //         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                 //     ),),
//                                 //   ),
//                                 // ),
//                                 // SizedBox(height: 8,),
//                                 // Container(
//                                 //   decoration: BoxDecoration(
//                                 //       borderRadius: BorderRadius.circular(8),
//                                 //       border: Border.all(color: Color(0XFF686868)),
//                                 //       boxShadow: [
//                                 //         BoxShadow(
//                                 //             offset: Offset(0, 1),
//                                 //             color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                 //             blurRadius: 2
//                                 //
//                                 //         )
//                                 //       ]
//                                 //   ),
//                                 //   child: ListTile(
//                                 //     contentPadding: EdgeInsetsGeometry.zero,
//                                 //     dense: true,
//                                 //     leading: Image.asset(AppIcons.metaMaskIcon),
//                                 //     title:  Text('MetaMask', style: TextStyle(
//                                 //         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                 //     ),),
//                                 //   ),
//                                 // ),
//                                 // SizedBox(height: 8,),
//                                 // Container(
//                                 //   decoration: BoxDecoration(
//                                 //       borderRadius: BorderRadius.circular(8),
//                                 //       border: Border.all(color: Color(0XFF686868)),
//                                 //       boxShadow: [
//                                 //         BoxShadow(
//                                 //             offset: Offset(0, 1),
//                                 //             color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                 //             blurRadius: 2
//                                 //
//                                 //         )
//                                 //       ]
//                                 //   ),
//                                 //   child: ListTile(
//                                 //     contentPadding: EdgeInsetsGeometry.zero,
//                                 //     dense: true,
//                                 //     leading: Image.asset(AppIcons.allWalletIcon),
//                                 //     title:  Text('all wallets', style: TextStyle(
//                                 //         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                 //     ),),
//                                 //     trailing: Container(
//                                 //       height: 24,
//                                 //       width: 36,
//                                 //       margin: EdgeInsets.symmetric(horizontal: 8),
//                                 //       decoration: BoxDecoration(
//                                 //         borderRadius: BorderRadius.circular(99),
//                                 //         gradient: LinearGradient(colors: [
//                                 //           Color(0XFFFC6240),
//                                 //           Color(0XFFF0BD00),
//                                 //         ])
//                                 //       ),
//                                 //       child: Center(
//                                 //         child: Text('43+', style: TextStyle(color: Colors.black),),
//                                 //       ),
//                                 //     ),
//                                 //   ),
//                                 // ),
//                                 //
//                                 // SizedBox(height: 20),
//                                 // Container(
//                                 //   height: 43,
//                                 //   width: double.infinity,
//                                 //   decoration: BoxDecoration(
//                                 //       borderRadius: BorderRadius.circular(100),
//                                 //       border: Border.all(color: Color(0XFFFC6240)),
//                                 //       gradient: LinearGradient(colors: [
//                                 //         AppColors.gradientColor40,
//                                 //         AppColors.gradientColorD00
//                                 //
//                                 //       ]),
//                                 //
//                                 //   ),
//                                 //   child: Center(
//                                 //     child: Text('Sign up', style: TextStyle(
//                                 //         color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
//                                 //     ),
//                                 //     ),
//                                 //   ),
//                                 // ),
//                                 //
//                                 // SizedBox(height: 16),
//                                 //
//                                 // Text(
//                                 //   textAlign: TextAlign.center,
//                                 //   'By clicking continue, you confirm that you have read and agree to our Terms of Service and Privacy Policy.', style: TextStyle(
//                                 //     color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w400
//                                 // ),),
//                               ],
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text('Choose your role', style: TextStyle(
//                                     color: Colors.white, fontSize: 14, fontWeight: FontWeight.w400
//                                 ),),
//                                 Text('You can always switch or add an Artist account later', style: TextStyle(
//                                     color: AppColors.greyColor68, fontSize: 12, fontWeight: FontWeight.w400
//                                 ),),
//                                 SizedBox(height: 16),
//                                 // contaienrs
//                                 Row(
//                                   spacing: 16,
//                                   children: [
//                                     Container(
//                                       height: 146,
//                                       width: 141,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(16),
//                                         // border: Border.all(color: AppColors.gradientColor40, width: 2),
//                                         gradient: LinearGradient(
//                                             begin: Alignment.topCenter,
//                                             end: Alignment.bottomCenter,
//                                             colors: [
//                                               AppColors.gradientColor2C,
//                                               AppColors.primaryColor0A,
//                                               AppColors.primaryColor0A,
//                                               AppColors.primaryColor0A,
//
//                                             ]),
//                                         border: GradientBoxBorder(
//                                           width: 2,
//                                           gradient: LinearGradient(
//                                             begin: Alignment.centerLeft,
//                                             end: Alignment.centerRight,
//                                             colors: [
//                                               Color(0XFFF0BD00),
//                                               Color(0XFFFC6240),
//
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(16),
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Image.asset(AppIcons.listenerIcon, scale: 4,),
//                                             SizedBox(height: 20,),
//                                             Text('I\'m a listener', style: TextStyle(
//                                                 color: Colors.white, fontSize: 14, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                             SizedBox(height: 8,),
//                                             Text('Discover music and earn tokens', style: TextStyle(
//                                                 color: Color(0XFF535862),
//                                                 fontSize: 12, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     Container(
//                                       height: 146,
//                                       width: 141,
//                                       decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           border: Border.all(color: AppColors.greyColor68, width: 2)
//
//                                       ),
//
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(16),
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Image.asset(AppIcons.artistIcon, scale: 4,),
//                                             SizedBox(height: 20),
//                                             Text('I\'m a artist', style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontSize: 14, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                             SizedBox(height: 8,),
//                                             Text('Share your music\nand grow', style: TextStyle(
//                                                 color: Color(0XFF535862),
//                                                 fontSize: 12, fontWeight: FontWeight.w300,
//                                                 fontFamily: 'Outfit-Regular'
//                                             ),),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 // listTiles view
//                                 SizedBox(height: 20),
//                                 Text('Connect wallet', style: TextStyle(
//                                     color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
//                                 ),),
//                                 SizedBox(height: 12),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(8),
//                                       border: Border.all(color: Color(0XFF686868)),
//                                       boxShadow: [
//                                         BoxShadow(
//                                             offset: Offset(0, 1),
//                                             color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                             blurRadius: 2
//
//                                         )
//                                       ]
//                                   ),
//                                   child: ListTile(
//                                     contentPadding: EdgeInsetsGeometry.zero,
//                                     dense: true,
//                                     leading: Image.asset(AppIcons.walletIcon),
//                                     title:  Text('wallet connect', style: TextStyle(
//                                         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                     ),),
//                                   ),
//                                 ),
//                                 SizedBox(height: 8,),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(8),
//                                       border: Border.all(color: Color(0XFF686868)),
//                                       boxShadow: [
//                                         BoxShadow(
//                                             offset: Offset(0, 1),
//                                             color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                             blurRadius: 2
//
//                                         )
//                                       ]
//                                   ),
//                                   child: ListTile(
//                                     contentPadding: EdgeInsetsGeometry.zero,
//                                     dense: true,
//                                     leading: Image.asset(AppIcons.walletIcon),
//                                     title:  Text('trust wallet', style: TextStyle(
//                                         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                     ),),
//                                   ),
//                                 ),
//                                 SizedBox(height: 8,),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(8),
//                                       border: Border.all(color: Color(0XFF686868)),
//                                       boxShadow: [
//                                         BoxShadow(
//                                             offset: Offset(0, 1),
//                                             color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                             blurRadius: 2
//
//                                         )
//                                       ]
//                                   ),
//                                   child: ListTile(
//                                     contentPadding: EdgeInsetsGeometry.zero,
//                                     dense: true,
//                                     leading: Image.asset(AppIcons.metaMaskIcon),
//                                     title:  Text('MetaMask', style: TextStyle(
//                                         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                     ),),
//                                   ),
//                                 ),
//                                 SizedBox(height: 8,),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(8),
//                                       border: Border.all(color: Color(0XFF686868)),
//                                       boxShadow: [
//                                         BoxShadow(
//                                             offset: Offset(0, 1),
//                                             color: Color(0XFF0A0D12).withValues(alpha: .05),
//                                             blurRadius: 2
//
//                                         )
//                                       ]
//                                   ),
//                                   child: ListTile(
//                                     contentPadding: EdgeInsetsGeometry.zero,
//                                     dense: true,
//                                     leading: Image.asset(AppIcons.allWalletIcon),
//                                     title:  Text('all wallets', style: TextStyle(
//                                         color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                                     ),),
//                                     trailing: Container(
//                                       height: 24,
//                                       width: 36,
//                                       margin: EdgeInsets.symmetric(horizontal: 8),
//                                       decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(99),
//                                           gradient: LinearGradient(colors: [
//                                             Color(0XFFFC6240),
//                                             Color(0XFFF0BD00),
//                                           ])
//                                       ),
//                                       child: Center(
//                                         child: Text('43+', style: TextStyle(color: Colors.black),),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//
//                                 SizedBox(height: 20),
//                                 Container(
//                                   height: 43,
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(100),
//                                     border: Border.all(color: Color(0XFFFC6240)),
//                                     gradient: LinearGradient(colors: [
//                                       AppColors.gradientColor40,
//                                       AppColors.gradientColorD00
//
//                                     ]),
//
//                                   ),
//                                   child: Center(
//                                     child: Text('Login', style: TextStyle(
//                                         color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
//                                     ),
//                                     ),
//                                   ),
//                                 ),
//
//
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//
//
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _GradientLabel extends StatelessWidget {
//   final String text;
//   const _GradientLabel(this.text);
//
//   @override
//   Widget build(BuildContext context) {
//     final TabController controller = DefaultTabController.of(context);
//
//     bool isSelected =
//         controller.index == controller.animation?.value.round();
//
//     return isSelected
//         ? ShaderMask(
//       shaderCallback: (bounds) => const LinearGradient(
//         colors: [Color(0xFFFFB36B), Color(0xFFFF6A00)],
//       ).createShader(bounds),
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: Colors.white, // required but ignored in shader
//           fontWeight: FontWeight.bold,
//           fontSize: 18,
//         ),
//       ),
//     )
//         : Text(
//       text,
//       style: const TextStyle(
//         fontSize: 18,
//         color: Colors.grey,
//       ),
//     );
//   }
// }
//
// class _CustomIndicator extends Decoration {
//   const _CustomIndicator();
//
//   @override
//   BoxPainter createBoxPainter([VoidCallback? onChanged]) {
//     return _CustomIndicatorPainter();
//   }
// }
//
// class _CustomIndicatorPainter extends BoxPainter {
//   @override
//   void paint(Canvas canvas, Offset offset, ImageConfiguration config) {
//     final double width = config.size!.width;
//     final double height = 6;
//
//     final Rect rect =
//     Offset(offset.dx, offset.dy) & Size(width, height);
//
//     final Paint paint = Paint()
//       ..shader = const LinearGradient(
//         colors: [
//           Color(0xFFFFB36B),
//           Color(0xFFFF6A00),
//         ],
//       ).createShader(rect)
//       ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
//
//     canvas.drawRect(rect, paint);
//   }
// }
//
//
//
// ///
//
// class SignUPContaner extends StatefulWidget {
//   const SignUPContaner({super.key});
//
//   @override
//   State<SignUPContaner> createState() => _SignUPContanerState();
// }
//
// class _SignUPContanerState extends State<SignUPContaner> {
//
//   int _currentStep = 1;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         /// step 1 signup
//         // child: Column(
//         //   children: [
//         //     SizedBox(height: 100,),
//         //     GradientDotStepper(
//         //       currentStep: _currentStep,
//         //       totalSteps: 3,
//         //       onTap: (step) {
//         //         setState(() {
//         //           _currentStep = step;
//         //         });
//         //       },
//         //     ),
//         //     SizedBox(height: 20,),
//         //     Row(
//         //       children: [
//         //         Text('Lets Get Started', style: TextStyle(color: Colors.white, fontSize: 18),),
//         //         SizedBox(width: 16,),
//         //         Text('1/3', style: TextStyle(color: Color(0XFFCECECE), fontSize: 18),),
//         //
//         //       ],
//         //     ),
//         //     SizedBox(height: 16),
//         //
//         //     Align(
//         //         alignment: Alignment.centerLeft,
//         //         child: Text('Nick', style: TextStyle(color: Color(0XFFCECECE), fontSize: 18),)),
//         //     SizedBox(height: 10),
//         //     TextFormField(
//         //       decoration: InputDecoration(
//         //         hintText: 'Express Your Self',
//         //         hintStyle: TextStyle(
//         //           color: Color(0XFF717680),
//         //           fontSize: 14,
//         //           fontWeight: FontWeight.w300,
//         //           fontFamily: 'Outfit-Regular'
//         //         ),
//         //         border: OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //         enabledBorder: OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //         focusedBorder:OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //
//         //       ),
//         //     ),
//         //
//         //     Align(
//         //         alignment: Alignment.centerLeft,
//         //         child: Text('Nick', style: TextStyle(color: Color(0XFFCECECE), fontSize: 18),)),
//         //     SizedBox(height: 10),
//         //     TextFormField(
//         //       decoration: InputDecoration(
//         //         hintText: 'Express Your Self',
//         //         hintStyle: TextStyle(
//         //             color: Color(0XFF717680),
//         //             fontSize: 14,
//         //             fontWeight: FontWeight.w300,
//         //             fontFamily: 'Outfit-Regular'
//         //         ),
//         //         border: OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //         enabledBorder: OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //         focusedBorder:OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //
//         //       ),
//         //     ),
//         //
//         //     Align(
//         //         alignment: Alignment.centerLeft,
//         //         child: Text('Nick', style: TextStyle(color: Color(0XFFCECECE), fontSize: 18),)),
//         //     SizedBox(height: 10),
//         //     TextFormField(
//         //       decoration: InputDecoration(
//         //         hintText: 'Express Your Self',
//         //         hintStyle: TextStyle(
//         //             color: Color(0XFF717680),
//         //             fontSize: 14,
//         //             fontWeight: FontWeight.w300,
//         //             fontFamily: 'Outfit-Regular'
//         //         ),
//         //         border: OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //         enabledBorder: OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //         focusedBorder:OutlineInputBorder(
//         //           borderRadius: BorderRadius.circular(8),
//         //           borderSide: BorderSide(color: Color(0XFF686868)),
//         //         ),
//         //
//         //       ),
//         //     ),
//         //
//         //     SizedBox(height: 40,),
//         //
//         //     Container(
//         //       height: 43,
//         //       width: double.infinity,
//         //       decoration: BoxDecoration(
//         //         borderRadius: BorderRadius.circular(100),
//         //         gradient: LinearGradient(
//         //             begin: Alignment.centerLeft,
//         //             end: Alignment.centerRight,
//         //             colors: [
//         //               Color(0XFFF0BD00),
//         //
//         //               Color(0XFFFC6240),
//         //
//         //
//         //         ])
//         //       ),
//         //       child: Center(
//         //         child: Text('Next Step', style: TextStyle(
//         //           color: Color(0XFF0A0A0A),
//         //           fontSize: 16,
//         //           fontWeight: FontWeight.w400,
//         //           fontFamily: 'Outfit-Regular'
//         //         ),),
//         //       ),
//         //     ),
//         //
//         //     SizedBox(height: 10,),
//         //
//         //     Padding(
//         //       padding: const EdgeInsets.symmetric(horizontal: 10),
//         //       child: Text(
//         //         textAlign: TextAlign.center,
//         //         'By clicking continue, you confirm that you have read\nand agree to our Terms of Service and Privacy Policy.', style: TextStyle(
//         //           color: Color(0XFFCECECE),
//         //           fontSize: 16,
//         //           fontWeight: FontWeight.w400,
//         //           fontFamily: 'Outfit-Regular'
//         //       ),),
//         //     ),
//         //
//         //
//         //
//         //
//         //
//         //
//         //   ],
//         // ),
//
//         /// step 2 signup
//         // child: Column(
//         //   crossAxisAlignment: CrossAxisAlignment.center,
//         //   mainAxisAlignment: MainAxisAlignment.center,
//         //   children: [
//         //     SizedBox(height: 10,),
//         //     GradientDotStepper(
//         //       currentStep: _currentStep,
//         //       totalSteps: 3,
//         //       onTap: (step) {
//         //         setState(() {
//         //           _currentStep = step;
//         //         });
//         //       },
//         //     ),
//         //     SizedBox(height: 20,),
//         //     SizedBox(height: 20),
//         //     Row(
//         //       children: [
//         //         Text('Connect wallet', style: TextStyle(
//         //             color: Color(0XFFFAFAFA),
//         //             fontSize: 14, fontWeight: FontWeight.w500,
//         //           fontFamily: 'Outfit-Regular'
//         //         ),),
//         //         SizedBox(width: 16,),
//         //         Text('2/3', style: TextStyle(
//         //             color: Color(0XFF717680),
//         //             fontSize: 14, fontWeight: FontWeight.w400,
//         //           fontFamily: 'Outfit-Regular'
//         //         ),),
//         //
//         //       ],
//         //
//         //     ),
//         //     SizedBox(height: 12),
//         //     Container(
//         //       decoration: BoxDecoration(
//         //           borderRadius: BorderRadius.circular(8),
//         //           border: Border.all(color: Color(0XFF686868)),
//         //           boxShadow: [
//         //             BoxShadow(
//         //                 offset: Offset(0, 1),
//         //                 color: Color(0XFF0A0D12).withValues(alpha: .05),
//         //                 blurRadius: 2
//         //
//         //             )
//         //           ]
//         //       ),
//         //       child: ListTile(
//         //         contentPadding: EdgeInsetsGeometry.zero,
//         //         dense: true,
//         //         leading: Image.asset(AppIcons.walletIcon),
//         //         title:  Text('wallet connect', style: TextStyle(
//         //             color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//         //         ),),
//         //       ),
//         //     ),
//         //
//         //     SizedBox(height: 8,),
//         //     Container(
//         //       decoration: BoxDecoration(
//         //           borderRadius: BorderRadius.circular(8),
//         //           border: Border.all(color: Color(0XFF686868)),
//         //           boxShadow: [
//         //             BoxShadow(
//         //                 offset: Offset(0, 1),
//         //                 color: Color(0XFF0A0D12).withValues(alpha: .05),
//         //                 blurRadius: 2
//         //
//         //             )
//         //           ]
//         //       ),
//         //       child: ListTile(
//         //         contentPadding: EdgeInsetsGeometry.zero,
//         //         dense: true,
//         //         leading: Image.asset(AppIcons.metaMaskIcon),
//         //         title:  Text('MetaMask', style: TextStyle(
//         //             color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//         //         ),),
//         //       ),
//         //     ),
//         //     SizedBox(height: 8,),
//         //     Container(
//         //       decoration: BoxDecoration(
//         //           borderRadius: BorderRadius.circular(8),
//         //           border: Border.all(color: Color(0XFF686868)),
//         //           boxShadow: [
//         //             BoxShadow(
//         //                 offset: Offset(0, 1),
//         //                 color: Color(0XFF0A0D12).withValues(alpha: .05),
//         //                 blurRadius: 2
//         //
//         //             )
//         //           ]
//         //       ),
//         //       child: ListTile(
//         //         contentPadding: EdgeInsetsGeometry.zero,
//         //         dense: true,
//         //         leading: Image.asset(AppIcons.allWalletIcon),
//         //         title:  Text('all wallets', style: TextStyle(
//         //             color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//         //         ),),
//         //         trailing: Container(
//         //           height: 24,
//         //           width: 36,
//         //           margin: EdgeInsets.symmetric(horizontal: 8),
//         //           decoration: BoxDecoration(
//         //               borderRadius: BorderRadius.circular(99),
//         //               gradient: LinearGradient(colors: [
//         //                 Color(0XFFFC6240),
//         //                 Color(0XFFF0BD00),
//         //               ])
//         //           ),
//         //           child: Center(
//         //             child: Text('43+', style: TextStyle(color: Colors.black),),
//         //           ),
//         //         ),
//         //       ),
//         //     ),
//         //
//         //     SizedBox(height: 20),
//         //     Container(
//         //       height: 43,
//         //       width: double.infinity,
//         //       decoration: BoxDecoration(
//         //         borderRadius: BorderRadius.circular(100),
//         //         border: Border.all(color: Color(0XFFFC6240)),
//         //         gradient: LinearGradient(colors: [
//         //           AppColors.gradientColor40,
//         //           AppColors.gradientColorD00
//         //
//         //         ]),
//         //
//         //       ),
//         //       child: Center(
//         //         child: Text('Sign up', style: TextStyle(
//         //             color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400,
//         //           fontFamily: 'Outfit-Regular'
//         //         ),
//         //         ),
//         //       ),
//         //     ),
//         //     SizedBox(height: 10),
//         //     Container(
//         //       height: 43,
//         //       width: double.infinity,
//         //       decoration: BoxDecoration(
//         //         borderRadius: BorderRadius.circular(100),
//         //         border: GradientBoxBorder(
//         //           width: 1,
//         //           gradient: LinearGradient(
//         //             begin: Alignment.centerLeft,
//         //             end: Alignment.centerRight,
//         //             colors: [
//         //               Color(0XFFF0BD00),
//         //               Color(0XFFFC6240),
//         //
//         //             ],
//         //           ),
//         //         ),
//         //         gradient: LinearGradient(
//         //             begin: Alignment.centerLeft,
//         //             end: Alignment.centerRight,
//         //             colors: [
//         //           Color(0XFF460E02),
//         //           Color(0XFF460E02),
//         //           Color(0XFF161616),
//         //
//         //
//         //         ]),
//         //
//         //
//         //       ),
//         //       child: Center(
//         //         child: GradientText(
//         //             text: 'Sign Up',
//         //             style: TextStyle(
//         //               fontSize: 16,
//         //               fontWeight: FontWeight.w400
//         //             ),
//         //             gradient: LinearGradient(
//         //                 begin: Alignment.centerLeft,
//         //                 end: Alignment.centerRight,
//         //                 colors: [
//         //                   Color(0XFFF0BD00),
//         //                   Color(0XFFFC6240),
//         //
//         //         ]))
//         //       ),
//         //     ),
//         //   ],
//         // ),
//         /// step 3 signup
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             SizedBox(height: 10,),
//             GradientDotStepper(
//               currentStep: _currentStep,
//               totalSteps: 3,
//               onTap: (step) {
//                 setState(() {
//                   _currentStep = step;
//                 });
//               },
//             ),
//             SizedBox(height: 20,),
//
//             Row(
//               children: [
//                 Text('Get Verified', style: TextStyle(
//                     color: Color(0XFFFAFAFA),
//                     fontSize: 14, fontWeight: FontWeight.w500,
//                     fontFamily: 'Outfit-Regular'
//                 ),),
//                 SizedBox(width: 16,),
//                 Text('3/3', style: TextStyle(
//                     color: Color(0XFF717680),
//                     fontSize: 14, fontWeight: FontWeight.w400,
//                     fontFamily: 'Outfit-Regular'
//                 ),),
//
//               ],
//
//             ),
//             SizedBox(height: 12),
//             Container(
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Color(0XFF686868)),
//                   boxShadow: [
//                     BoxShadow(
//                         offset: Offset(0, 1),
//                         color: Color(0XFF0A0D12).withValues(alpha: .05),
//                         blurRadius: 2
//
//                     )
//                   ]
//               ),
//               child: ListTile(
//                 dense: true,
//                 leading: Image.asset(AppIcons.tiktokIconImg, scale: 4,),
//                 title:  Text('Got verified with TikTok', style: TextStyle(
//                     color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600,
//                   fontFamily: 'Outfit-Regular'
//                 ),),
//               ),
//             ),
//
//             SizedBox(height: 8,),
//             Container(
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Color(0XFF686868)),
//                   boxShadow: [
//                     BoxShadow(
//                         offset: Offset(0, 1),
//                         color: Color(0XFF0A0D12).withValues(alpha: .05),
//                         blurRadius: 2
//
//                     )
//                   ]
//               ),
//               child: ListTile(
//                 contentPadding: EdgeInsetsGeometry.zero,
//                 dense: true,
//                 leading: Image.asset(AppIcons.twitterIconImg, scale: 4,),
//                 title:  Text('Got verified with X', style: TextStyle(
//                     color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
//                 ),),
//               ),
//             ),
//
//
//             SizedBox(height: 20),
//             Container(
//               height: 43,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(100),
//                 border: Border.all(color: Color(0XFFFC6240)),
//                 gradient: LinearGradient(colors: [
//                   AppColors.gradientColor40,
//                   AppColors.gradientColorD00
//
//                 ]),
//
//               ),
//               child: Center(
//                 child: Text('Sign up', style: TextStyle(
//                     color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400,
//                     fontFamily: 'Outfit-Regular'
//                 ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             Container(
//               height: 43,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(100),
//                 border: GradientBoxBorder(
//                   width: 1,
//                   gradient: LinearGradient(
//                     begin: Alignment.centerLeft,
//                     end: Alignment.centerRight,
//                     colors: [
//                       Color(0XFFF0BD00),
//                       Color(0XFFFC6240),
//
//                     ],
//                   ),
//                 ),
//                 gradient: LinearGradient(
//                     begin: Alignment.centerLeft,
//                     end: Alignment.centerRight,
//                     colors: [
//                       Color(0XFF460E02),
//                       Color(0XFF460E02),
//                       Color(0XFF161616),
//
//
//                     ]),
//
//
//               ),
//               child: Center(
//                   child: GradientText(
//                       text: 'Sign Up',
//                       style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w400
//                       ),
//                       gradient: LinearGradient(
//                           begin: Alignment.centerLeft,
//                           end: Alignment.centerRight,
//                           colors: [
//                             Color(0XFFF0BD00),
//                             Color(0XFFFC6240),
//
//                           ]))
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// ///
//
//
//
