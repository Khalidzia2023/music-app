// import 'package:air_app/presentation/view/password_screens/change_password.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../constant/app_assets.dart';
// import '../../constant/app_colors.dart';
// import '../profile_screen/edit_profile.dart';
//
// class RewardsScreenView extends StatefulWidget {
//   const RewardsScreenView({super.key});
//
//   @override
//   State<RewardsScreenView> createState() => _RewardsScreenViewState();
// }
//
// class _RewardsScreenViewState extends State<RewardsScreenView>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   int _selectedIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _tabController.addListener(() {
//       setState(() {}); // Rebuild to update gradient on selected tab
//     });
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   final List<Map<String, String>> songs = const [
//     {
//       "title": "Girls That Dance",
//       "artist": "BY LIAM CARTER",
//       "duration": "3:26",
//     },
//     {
//       "title": "Girls That Dance",
//       "artist": "BY LIAM CARTER",
//       "duration": "3:26",
//     },
//     {
//       "title": "Girls That Dance",
//       "artist": "BY LIAM CARTER",
//       "duration": "3:26",
//     },
//     {
//       "title": "Girls That Dance",
//       "artist": "BY LIAM CARTER",
//       "duration": "3:26",
//     },
//     {
//       "title": "Girls That Dance",
//       "artist": "BY LIAM CARTER",
//       "duration": "3:26",
//     },
//   ];
//
//   final List<String> genres = [
//     "Hip-Hop",
//     "Indie",
//     "Electronic",
//     "Rap",
//     "R&B & Soul",
//     "Dance",
//     "House",
//     "Folk",
//     "Experimental",
//     "Ambient",
//     "Techno",
//     "Pop",
//     "Indie",
//     "Ambient",
//     "Rap",
//     "Dance & EDM",
//     "R&B & Soul",
//     "Rock",
//     "Hip-Hop",
//     "Indie",
//     "Folk",
//     "Ambient",
//     "Techno",
//   ];
//
//   bool isOn = false;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primaryColor0A,
//       drawer: const Drawer(),
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         iconTheme: const IconThemeData(color: Colors.white),
//         actions: [
//           Image.asset(AppIcons.appLogoIcon, scale: 4.4),
//           const SizedBox(width: 80),
//           Image.asset(AppIcons.searchIcon, scale: 4),
//           const SizedBox(width: 10),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.orange,
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.explore_outlined),
//             activeIcon: Icon(Icons.explore),
//             label: "Explore",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.library_music_outlined),
//             activeIcon: Icon(Icons.library_music),
//             label: "Library",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             activeIcon: Icon(Icons.person),
//             label: "Profile",
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 10),
//             child: Row(
//               children: [
//                 Text(
//                   "My ",
//                   style: TextStyle(fontSize: 22, color: Color(0XFFACACAC), fontFamily: 'Outfit-SemiBold'),
//                 ),
//                 Text(
//                   " Profile",
//                   style: TextStyle(fontSize: 22, color: Colors.white, fontFamily: 'Outfit-SemiBold'),
//                 ),
//
//               ],
//             ),
//           ),
//
//           // Tabs with gradient only on selected
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: TabBar(
//               controller: _tabController,
//               labelPadding: const EdgeInsets.symmetric(vertical: 16),
//               indicatorColor: Colors.transparent,
//               dividerColor: Colors.transparent,
//               labelStyle: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//               unselectedLabelStyle: const TextStyle(fontSize: 16),
//               unselectedLabelColor: Colors.grey,
//               tabs: [
//                 _buildTab("Personal date", 0),
//                 _buildTab("Settings", 1),
//                 _buildTab("Messages", 2),
//                 _buildTab("Rewards", 3),
//
//               ],
//             ),
//           ),
//
//           // TabBarView
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 // All contents here
//                 PersonalDateTab(),
//                 // Profiles content here
//                 SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20),
//                       // filters & most relevant
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           spacing: 10,
//                           children: [
//                             GestureDetector(
//                               onTap:(){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordView()));
//                               },
//                               child: Container(
//                                 height: 42,
//                                 width: 170,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(100),
//                                   border: Border.all(
//                                     color: Color(0XFFFC6240),
//                                     width: 1,
//                                   ),
//                                   gradient: LinearGradient(
//                                     colors: [
//                                       AppColors.backgroundColor,
//                                       AppColors.orangeColor02,
//                                     ],
//                                   ),
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceEvenly,
//                                   children: [
//                                     Icon(Icons.lock, color: Color(0XFFFC6240)),
//                                     Text(
//                                       'Change password',
//                                       style: TextStyle(
//                                         color: AppColors.gradientColor40,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w300,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             Container(
//                               height: 42,
//                               width: 112,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(100),
//                                 border: Border.all(
//                                   color: Color(0XFFFC6240),
//                                   width: 1,
//                                 ),
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     AppColors.backgroundColor,
//                                     AppColors.orangeColor02,
//                                   ],
//                                 ),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment:
//                                 MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Sign out',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//
//                                   Icon(
//                                     Icons.logout,
//                                     color: Color(0XFFFC6240),
//                                     size: 16,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: Row(
//                           children: [
//                             Text(
//                               "Settings  ",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 color: Color(0XFFACACAC),
//                                 fontFamily: 'Outfit-Regular'
//                               ),
//                             ),
//                             Text(
//                               " General",
//                               style: TextStyle(fontSize: 22, color: Colors.white, fontFamily: 'Outfit-Regular'),
//                             ),
//                           ],
//                         ),
//                       ),
//                       // Welcome to Horrorwood container
//                       Container(
//                         width: 340,
//
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: ListTile(
//                           title: Text(
//                             'Inbox Settings',
//                             style: TextStyle(
//                               fontSize: 18,
//                               color: Color(0XFFFFFFFF),
//                             ),
//                           ),
//                           subtitle: Text(
//                             'Configure who is able to send\nmessages to your inbox.',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Color(0XFFCECECE),
//                             ),
//                           ),
//                           trailing: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Image.asset(AppImages.allProfilesImg, scale: 4),
//                               SizedBox(width: 10),
//
//                               GradientIcon(
//                                 icon: Icons.chevron_right,
//                                 size: 20,
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     Color(0xFFFC6240),
//                                     Color(0xFFF0BD00),
//                                   ],
//                                 ),
//                               ),
//
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Container(
//                         width: 340,
//
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: ListTile(
//                           title: Text(
//                             'Comments Settings',
//                             style: TextStyle(
//                               fontSize: 18,
//                               color: Color(0XFFFFFFFF),
//                             ),
//                           ),
//                           subtitle: Text(
//                             'Prevent certain users from commenting on your tracks.',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Color(0XFFCECECE),
//                             ),
//                           ),
//                           trailing: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Image.asset(AppImages.twoProfilesImg, scale: 4),
//                               SizedBox(width: 10),
//                               Icon(
//                                 CupertinoIcons.right_chevron,
//                                 color: Colors.deepOrange,
//                                 size: 18,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Container(
//                         width: 340,
//                         height: 100,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: ListTile(
//                           title: Text(
//                             'Configure Notifications',
//                             style: TextStyle(
//                               fontSize: 18,
//                               color: Color(0XFFFFFFFF),
//                             ),
//                           ),
//                           subtitle: Text(
//                             'Allow receiving all types of\nNotifications,',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Color(0XFFCECECE),
//                             ),
//                           ),
//                           trailing: GradientSwitch(
//                             value: isOn,
//                             onChanged: (val) {
//                               setState(() {
//                                 isOn = val;
//                               });
//                             },
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       // image container
//                       Container(
//                         width: 340,
//                         height: 200,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           gradient: LinearGradient(
//                             colors: [
//                               AppColors.backgroundColor,
//                               AppColors.orangeColor02,
//                             ],
//                           ),
//                             border: Border(
//                               // top: BorderSide.none,
//                               left: BorderSide(color: Color(0XFFFC6240)),
//                               right: BorderSide(color: Color(0XFFFC6240)),
//                               bottom: BorderSide(color: Color(0XFFFC6240)),
//                             )
//                         ),
//
//                         child: Column(
//                           children: [
//                             SizedBox(height: 30),
//                             Text(
//                               'Download the Desktop App',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w400,
//                                 fontFamily: 'Outfit-Bold'
//                               ),
//                             ),
//                             SizedBox(height: 10),
//                             Text(
//                               textAlign: TextAlign.center,
//                               ' Suggests downloading the AIR\nApp.',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w400,
//                                   fontFamily: 'Outfit-Regular'
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Container(
//                               height: 43,
//                               width: 174,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(100),
//                                 gradient: LinearGradient(colors: [
//                                   Color(0XFFFC6240),
//                                   Color(0XFFF0BD00),
//                                 ]),
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   'Get The App',
//                                   style: TextStyle(
//                                     color: AppColors.primaryColor0A,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w400,
//                                       fontFamily: 'Outfit-Regular'
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Container(
//                         width: 340,
//                         height: 200,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: Column(
//                           children: [
//                             SizedBox(height: 40),
//                             Text(
//                               'Listening History',
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 color: Color(0XFFFFFFFF),
//                                 fontFamily: 'Outfit-Bold'
//                               ),
//                             ),
//                             SizedBox(height: 10),
//                             Text(
//                               textAlign: TextAlign.center,
//                               'Lets you review songs you’ve\nlistened to on AIR.',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0XFFCECECE),
//                                   fontFamily: 'Outfit-Regular'
//                               ),
//                             ),
//                             SizedBox(height: 24),
//                             Container(
//                               height: 42,
//                               width: 210,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(100),
//                                 border: Border.all(
//                                   color: Color(0XFFFC6240),
//                                   width: 1,
//                                 ),
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     AppColors.backgroundColor,
//                                     AppColors.orangeColor02,
//                                   ],
//                                 ),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment:
//                                 MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'View Listening History',
//                                     style: TextStyle(
//                                         color: AppColors.gradientColor40,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w300,
//                                         fontFamily: 'Outfit-Regular'
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Row(
//                           children: [
//                             Text(
//                               "Account ",
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 color: Color(0XFFACACAC),
//                                   fontFamily: 'Outfit-Regular'
//                               ),
//                             ),
//                             Text(
//                               " Managament",
//                               style: TextStyle(fontSize: 22, color: Colors.white,
//                                   fontFamily: 'Outfit-Regular'
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Container(
//                         width: 340,
//                         height: 100,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: ListTile(
//                           title: Text(
//                             'Accounts managing you',
//                             style: TextStyle(
//                               fontSize: 18,
//                               color: Color(0XFFFFFFFF),
//                             ),
//                           ),
//                           subtitle: Text(
//                             'Invite other AIR users to make\nchanges to your account on your\nbehalf.',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Color(0XFFCECECE),
//                             ),
//                           ),
//                           trailing: Icon(
//                             CupertinoIcons.right_chevron,
//                             color: Colors.deepOrange,
//                             size: 18,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Container(
//                         width: 340,
//                         height: 100,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: ListTile(
//                           title: Text(
//                             'Accounts managing you',
//                             style: TextStyle(
//                               fontSize: 18,
//                               color: Color(0XFFFFFFFF),
//                             ),
//                           ),
//                           subtitle: Text(
//                             'Invite other AIR users to make\nchanges to your account on your\nbehalf.',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Color(0XFFCECECE),
//                             ),
//                           ),
//                           trailing: Icon(
//                             CupertinoIcons.right_chevron,
//                             color: Colors.deepOrange,
//                             size: 18,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Row(
//                           children: [
//                             Text(
//                               "Payments ",
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 color: Color(0XFFACACAC),
//                               ),
//                             ),
//                             Text(
//                               " Settings",
//                               style: TextStyle(fontSize: 22, color: Colors.white),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Container(
//                         width: 340,
//                         height: 160,
//                         padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: AppColors.backgroundColor,
//                         ),
//
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//
//                             Text(
//                               'Payout Wallet',
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 color: Color(0XFFFFFFFF),
//                                   fontFamily: 'Outfit-Bold'
//                               ),
//                             ),
//                             SizedBox(height: 12),
//                             Text(
//                               'Automatically send USDC earned on Audius\nto an external Solana wallet.',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0XFFCECECE),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Container(
//                               height: 42,
//                               width: 207,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(100),
//                                 border: Border.all(
//                                   color: Color(0XFFFC6240),
//                                   width: 1,
//                                 ),
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     AppColors.backgroundColor,
//                                     AppColors.orangeColor02,
//                                   ],
//                                 ),
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   'Update Payout Wallet',
//                                   style: TextStyle(
//                                     color: AppColors.gradientColor40,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w300,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                     ],
//                   ),
//                 ),
//                 // Tracks content here
//                 SingleChildScrollView(
//                   /// main screen
//                   // child: Column(
//                   //   children: [
//                   //     SizedBox(height: 20),
//                   //     Container(
//                   //       height: 60,
//                   //       width: double.infinity,
//                   //       color: AppColors.backgroundColor,
//                   //       child: Row(
//                   //         children: [
//                   //           SizedBox(width: 40,),
//                   //           Image.asset(AppIcons.searchIcon, scale: 4,),
//                   //           SizedBox(width: 18,),
//                   //           Text('Search', style: TextStyle(
//                   //             color: Colors.white,
//                   //             fontSize: 18,
//                   //             fontWeight: FontWeight.w400,
//                   //             fontFamily: 'Outfit-Regular'
//                   //           ),)
//                   //         ],
//                   //       ),
//                   //     ),
//                   //
//                   //     // listTile contents
//                   //     SizedBox(height: 10),
//                   //     Container(
//                   //       height: 60,
//                   //       width: double.infinity,
//                   //       color: AppColors.backgroundColor,
//                   //       child: ListTile(
//                   //         leading: Image.asset(AppImages.profileImage, scale: 4,),
//                   //         title: Row(
//                   //           children: [
//                   //             Text('Cameron Williamson', style: TextStyle(
//                   //               color: Color(0XFFCECECE),
//                   //               fontSize: 16,
//                   //               fontWeight: FontWeight.w300,
//                   //               fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //             Spacer(),
//                   //             Text('11:25', style: TextStyle(
//                   //                 color: Color(0XFFCECECE),
//                   //                 fontSize: 16,
//                   //                 fontWeight: FontWeight.w300,
//                   //                 fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //           ],
//                   //         ),
//                   //         subtitle: Row(
//                   //           children: [
//                   //             Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ',
//                   //               style: TextStyle(
//                   //               color: Color(0XFFCECECE),
//                   //               fontSize: 12,
//                   //               fontWeight: FontWeight.w300,
//                   //               fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //             Spacer(),
//                   //             Container(
//                   //               height: 24,
//                   //               width: 24,
//                   //               decoration: BoxDecoration(
//                   //                 shape: BoxShape.circle,
//                   //                 gradient: LinearGradient(colors: [
//                   //                   Color(0XFFFC6240),
//                   //                   Color(0XFFF0BD00),
//                   //                 ])
//                   //               ),
//                   //               child: Center(
//                   //                 child: Text('4', style: TextStyle(
//                   //                     color: Color(0XFF161616),
//                   //                     fontSize: 16,
//                   //                     fontWeight: FontWeight.w300,
//                   //                     fontFamily: 'Outfit-Regular'
//                   //                 ),),
//                   //               ),
//                   //             ),
//                   //           ],
//                   //         ),
//                   //       )
//                   //     ),
//                   //     SizedBox(height: 10),
//                   //     Container(
//                   //         height: 80,
//                   //         width: double.infinity,
//                   //         color: AppColors.backgroundColor,
//                   //         child: ListTile(
//                   //           leading: Image.asset(AppImages.profileImage, scale: 4,),
//                   //           title: Row(
//                   //             children: [
//                   //               Text('Cameron Williamson', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //               Spacer(),
//                   //               Text('11:25', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //             ],
//                   //           ),
//                   //           subtitle: Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ',
//                   //             style: TextStyle(
//                   //                 color: Color(0XFFCECECE),
//                   //                 fontSize: 12,
//                   //                 fontWeight: FontWeight.w300,
//                   //                 fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //         )
//                   //     ),
//                   //     SizedBox(height: 10),
//                   //     Container(
//                   //         height: 60,
//                   //         width: double.infinity,
//                   //         decoration: BoxDecoration(
//                   //           gradient: LinearGradient(colors: [
//                   //             AppColors.backgroundColor,
//                   //             Color(0XFF460E02),
//                   //           ]),
//                   //           border: Border(
//                   //             bottom: BorderSide(color: Color(0XFF460E02),),
//                   //             left: BorderSide(color: Color(0XFF460E02),),
//                   //             right: BorderSide(color: Color(0XFF460E02),),
//                   //           )
//                   //         ),
//                   //         child: ListTile(
//                   //           leading: Image.asset(AppImages.profileImage, scale: 4,),
//                   //           title: Row(
//                   //             children: [
//                   //               Text('Cameron Williamson', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //               Spacer(),
//                   //               Text('11:25', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //             ],
//                   //           ),
//                   //           subtitle: Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ',
//                   //             style: TextStyle(
//                   //                 color: Color(0XFFCECECE),
//                   //                 fontSize: 12,
//                   //                 fontWeight: FontWeight.w300,
//                   //                 fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //         )
//                   //     ),
//                   //     Container(
//                   //         height: 60,
//                   //         width: double.infinity,
//                   //         color: AppColors.backgroundColor,
//                   //         child: ListTile(
//                   //           leading: Image.asset(AppImages.profileImage, scale: 4,),
//                   //           title: Row(
//                   //             children: [
//                   //               Text('Cameron Williamson', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //               Spacer(),
//                   //               Text('11:25', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //             ],
//                   //           ),
//                   //           subtitle: Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ',
//                   //             style: TextStyle(
//                   //                 color: Color(0XFFCECECE),
//                   //                 fontSize: 12,
//                   //                 fontWeight: FontWeight.w300,
//                   //                 fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //         )
//                   //     ),
//                   //     SizedBox(height: 10),
//                   //     Container(
//                   //         height: 60,
//                   //         width: double.infinity,
//                   //         color: AppColors.backgroundColor,
//                   //         child: ListTile(
//                   //           leading: Image.asset(AppImages.profileImage, scale: 4,),
//                   //           title: Row(
//                   //             children: [
//                   //               Text('Cameron Williamson', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //               Spacer(),
//                   //               Text('11:25', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //             ],
//                   //           ),
//                   //           subtitle: Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ',
//                   //             style: TextStyle(
//                   //                 color: Color(0XFFCECECE),
//                   //                 fontSize: 12,
//                   //                 fontWeight: FontWeight.w300,
//                   //                 fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //         )
//                   //     ),
//                   //     SizedBox(height: 10),
//                   //     Container(
//                   //         height: 60,
//                   //         width: double.infinity,
//                   //         color: AppColors.backgroundColor,
//                   //         child: ListTile(
//                   //           leading: Image.asset(AppImages.profileImage, scale: 4,),
//                   //           title: Row(
//                   //             children: [
//                   //               Text('Cameron Williamson', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //               Spacer(),
//                   //               Text('11:25', style: TextStyle(
//                   //                   color: Color(0XFFCECECE),
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w300,
//                   //                   fontFamily: 'Outfit-Regular'
//                   //               ),),
//                   //             ],
//                   //           ),
//                   //           subtitle:Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ',
//                   //             style: TextStyle(
//                   //                 color: Color(0XFFCECECE),
//                   //                 fontSize: 12,
//                   //                 fontWeight: FontWeight.w300,
//                   //                 fontFamily: 'Outfit-Regular'
//                   //             ),),
//                   //         )
//                   //     ),
//                   //   ],
//                   // ),
//                   /// while no sms
//                   // child: Column(
//                   //   children: [
//                   //     Container(
//                   //       height: 215,
//                   //       width: 335,
//                   //       decoration: BoxDecoration(
//                   //         borderRadius: BorderRadius.circular(8),
//                   //         color: Color(0XFF161616),
//                   //       ),
//                   //       child: Column(
//                   //         mainAxisAlignment: MainAxisAlignment.center,
//                   //         children: [
//                   //           Image.asset(AppIcons.emptyIcon, scale: 4,),
//                   //           SizedBox(height: 10,),
//                   //           Text('Nothing Here Yet', style: TextStyle(color: Colors.white, fontSize: 20, fontFamily: 'Outfit_Regular', fontWeight: FontWeight.w400),),
//                   //           Text('Start a Conversation!', style: TextStyle(color: Colors.white, fontSize: 14, fontFamily: 'Outfit_Regular', fontWeight: FontWeight.w400),),
//                   //
//                   //         ],
//                   //       ),
//                   //     ),
//                   //     SizedBox(height: 10,),
//                   //     Image.asset(AppImages.tempConversationImg, scale: 4,)
//                   //   ],
//                   // ),
//                   /// while sms starts
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       children: [
//
//                         /// LEFT MESSAGE (Border Gradient)
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Avatar
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(50),
//                               child: Image.asset(
//                                 AppImages.profileImage,
//                                 height: 40,
//                                 width: 40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//
//                             /// Bubble with gradient border
//                             Expanded(
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(14),
//                                   gradient: const LinearGradient(
//                                     colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
//                                   ),
//                                 ),
//                                 padding: const EdgeInsets.all(1.5), // border width
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 14, vertical: 12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.black,
//                                     borderRadius: BorderRadius.circular(14),
//                                   ),
//                                   child: const Text(
//                                     "Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry. "
//                                         "Lorem Ipsum Has Been The Industry's Standard Dummy Text",
//                                     style: TextStyle(
//                                       color: Colors.white70,
//                                       fontSize: 13,
//                                       height: 1.4,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 4),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 48, top: 12),
//                           child: Align(
//                             alignment: Alignment.centerLeft,
//                             child: const Text(
//                               "08:02 Am",
//                               style: TextStyle(color: Colors.white38, fontSize: 11),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 25),
//
//                         /// RIGHT MESSAGE (Full Gradient Background)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Bubble
//                             Expanded(
//                               child: Container(
//                                 margin: const EdgeInsets.only(right: 10),
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 14, vertical: 12),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(14),
//                                   gradient: const LinearGradient(
//                                     colors: [ Color(0xFF460E02), AppColors.backgroundColor],
//                                   ),
//                                 ),
//                                 child: const Text(
//                                   "Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry. "
//                                       "Lorem Ipsum Has Been The Industry's Standard Dummy Text",
//                                   style: TextStyle(
//                                     color: Color(0XFFCECECE),
//                                     fontSize: 13,
//                                     height: 1.4,
//                                     fontWeight: FontWeight.w400,
//                                     fontFamily: 'Outfit-Regular'
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             /// Right Avatar
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(50),
//                               child: Image.asset(
//                                 AppImages.profileGirlImage,
//                                 height: 40,
//                                 width: 40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 4),
//                         Padding(
//                           padding: const EdgeInsets.only(top: 12),
//                           child: const Align(
//                             alignment: Alignment.centerLeft,
//                             child: Text(
//                               "08:02 Am",
//                               style: TextStyle(color: Colors.white38, fontSize: 11),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 240),
//                         Container(
//                           height: 64,
//                           width: 330,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             border: Border(left: BorderSide(color: Color(0XFF90402E)))
//                           ),
//                           child: Row(
//                             children: [
//                               Text('Write here...', style: TextStyle(color: Colors.white),),
//
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 // Albums content here
//                 SingleChildScrollView(
//                   child: Center(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//
//                         Container(
//                           height: 178,
//                           width: 340,
//                           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
//                           decoration: BoxDecoration(
//                             color: AppColors.backgroundColor,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Image.asset(AppIcons.getPaidIcon, scale: 4,),
//                                   Spacer(),
//                                   Container(
//                                     height: 28,
//                                     width: 54,
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(100),
//                                         border: Border.all(color: Colors.deepOrange)
//                                     ),
//                                     child: Center(
//                                       child: Text('New', style: TextStyle(
//                                           color: Colors.deepOrange,
//                                           fontWeight: FontWeight.w400,
//                                           fontSize: 18
//                                       ),),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               SizedBox(height: 20,),
//                               Text('Remix Contest Winner', style: TextStyle(fontSize: 18, color: Colors.white),),
//                               SizedBox(height: 10,),
//                               Text('Win a remix contest hosted by a verified artist, and you may earn a reward!', style: TextStyle(fontSize: 14, color: Colors.white),),
//                             ],
//                           ),
//                         ),
//                         SizedBox(height: 10,),
//                         Container(
//                           height: 178,
//                           width: 340,
//                           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
//                           decoration: BoxDecoration(
//                             color: AppColors.backgroundColor,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Image.asset(AppIcons.getPaidIcon, scale: 4,),                                  Spacer(),
//                                   Container(
//                                     height: 28,
//                                     width: 54,
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(100),
//                                         border: Border.all(color: Colors.deepOrange)
//                                     ),
//                                     child: Center(
//                                       child: Text('New', style: TextStyle(
//                                           color: Colors.deepOrange,
//                                           fontWeight: FontWeight.w400,
//                                           fontSize: 18
//                                       ),),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               SizedBox(height: 20,),
//                               Text('Tastemaker', style: TextStyle(fontSize: 18, color: Colors.white),),
//                               SizedBox(height: 10,),
//                               Text('Discover and interact with a new track before it hits trending to earn an \$AUDIO reward.', style: TextStyle(fontSize: 14, color: Colors.white),),
//                             ],
//                           ),
//                         ),
//                         SizedBox(height: 10,),
//                         Container(
//                           height: 178,
//                           width: 340,
//                           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
//                           decoration: BoxDecoration(
//                             color: AppColors.backgroundColor,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Image.asset(AppIcons.getPaidIcon, scale: 4,),                                  Spacer(),
//                                   Container(
//                                     height: 28,
//                                     width: 54,
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(100),
//                                         border: Border.all(color: Colors.deepOrange)
//                                     ),
//                                     child: Center(
//                                       child: Text('New', style: TextStyle(
//                                           color: Colors.deepOrange,
//                                           fontWeight: FontWeight.w400,
//                                           fontSize: 18
//                                       ),),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               SizedBox(height: 20,),
//                               Text('Remix Contest Winner', style: TextStyle(fontSize: 18, color: Colors.white),),
//                               SizedBox(height: 10,),
//                               Text('Win a remix contest hosted by a verified artist, and you may earn a reward!', style: TextStyle(fontSize: 14, color: Colors.white),),
//                             ],
//                           ),
//                         ),
//
//
//
//
//
//                       ],
//                     ),
//                   ),
//                 ),
//
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _chip(String title) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//       decoration: BoxDecoration(
//         color: const Color(0XFF161616),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: const Color(0XFF403E3E)),
//       ),
//       child: Text(
//         title,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 14,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }
//
//   Widget _colorChips(String title) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//       decoration: BoxDecoration(
//         color: const Color(0XFF161616),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: const Color(0XFFFC6240)),
//       ),
//       child: Text(
//         title,
//         style: const TextStyle(
//           color: Color(0XFFF0BD00),
//           fontSize: 14,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }
//
//   // Helper method to build tab with conditional gradient
//   Widget _buildTab(String text, int index) {
//     bool isSelected = _tabController.index == index;
//
//     if (isSelected) {
//       return ShaderMask(
//         shaderCallback: (bounds) => const LinearGradient(
//           colors: [Color(0XFFFC6240), Color(0XFFF0BD00)],
//         ).createShader(bounds),
//         child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w300, fontSize: 12,  fontFamily: 'Outfit-Regular'),),
//       );
//     } else {
//       return Text(text, style: const TextStyle(color: Color(0XFFCECECE),  fontWeight: FontWeight.w300, fontSize: 12,  fontFamily: 'Outfit-Regular'));
//     }
//   }
// }
//
// class PersonalDateTab extends StatelessWidget {
//   const PersonalDateTab({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           // filters & most relevant
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               spacing: 10,
//               children: [
//                 Container(
//                   height: 32,
//                   width: 93,
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(100),
//                       border: Border.all(
//                           color: Color(0XFFFC6240), width: 1),
//                       gradient: LinearGradient(colors: [
//                         AppColors.backgroundColor,
//                         AppColors.orangeColor02,
//                       ])
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment
//                         .spaceEvenly,
//                     children: [
//                       Text('Share', style: TextStyle(
//                           color: AppColors.gradientColor40,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w300
//                       ),),
//
//                       Icon(Icons.share,
//                           color: Color(0XFFFC6240), size: 14)
//                     ],
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: (){
//                     Navigator.push(
//                         context, MaterialPageRoute(builder:
//                         (context) => EditProfileScreenView()));
//                   },
//                   child: Container(
//                     height: 32,
//                     width: 124,
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(100),
//                         border: Border.all(
//                             color: Color(0XFFFC6240), width: 1),
//                         gradient: LinearGradient(colors: [
//                           AppColors.backgroundColor,
//                           AppColors.orangeColor02,
//                         ])
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Icon(Icons.edit,
//                           color: Color(0XFFFC6240), size: 16,),
//
//                         Text('Edit Profile', style: TextStyle(
//                             color: AppColors.gradientColor40,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w300
//                         ),),
//
//
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 20),
//
//           Container(
//             height: 226,
//             width: 335,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//
//                 border: Border.all(color: Color(0XFFFC6240), )
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//
//                 ListTile(
//                   leading: Image.asset(AppImages.profileGirlImage, height: 56, width: 56,),
//                   title: Text('Jane Cooper', style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                     fontWeight: FontWeight.w400,
//                     fontFamily: 'Outfit-SemiBold'
//                   ),),
//                   subtitle: Text('dolores.chambers@example.com', style: TextStyle(
//                     color: Color(0XFFFC6240),
//                     fontSize: 14,
//                     fontWeight: FontWeight.w400,
//                       fontFamily: 'Outfit-Regular',
//                   ),),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   spacing: 14,
//                   children: [
//                     Image.asset(AppIcons.facebookIcon, scale: 4,),
//                     Image.asset(AppIcons.instaIcon, scale: 4,),
//                     Image.asset(AppIcons.whatsappIcon, scale: 4,),
//                     Image.asset(AppIcons.facebookIcon, scale: 4,),
//                   ],
//                 ),
//                 SizedBox(height: 36),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   spacing: 12,
//                   children: [
//                     Container(
//                       width: 84,
//                       height: 52,
//                       decoration: BoxDecoration(
//                           gradient: LinearGradient(colors: [
//                             AppColors.backgroundColor,
//                             AppColors.orangeColor02
//                           ]),
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Color(0XFFFC6240))
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text('3', style: TextStyle(color: Colors.white),),
//                           Text('Playlists', style: TextStyle(color: Color(0XFFFC6240)),),
//
//                         ],
//                       ),
//                     ),
//                     Container(
//                       width: 84,
//                       height: 52,
//                       decoration: BoxDecoration(
//                           gradient: LinearGradient(colors: [
//                             AppColors.backgroundColor,
//                             AppColors.orangeColor02
//                           ]),
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Color(0XFFFC6240))
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text('3', style: TextStyle(color: Colors.white),),
//                           Text('Playlists', style: TextStyle(color: Color(0XFFFC6240)),),
//
//                         ],
//                       ),
//                     ),
//                     Container(
//                       width: 84,
//                       height: 52,
//                       decoration: BoxDecoration(
//                           gradient: LinearGradient(colors: [
//                             AppColors.backgroundColor,
//                             AppColors.orangeColor02
//                           ]),
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Color(0XFFFC6240))
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text('3', style: TextStyle(color: Colors.white),),
//                           Text('Playlists', style: TextStyle(color: Color(0XFFFC6240)),),
//
//                         ],
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           SizedBox(height: 16),
//
//           Container(
//             height: 226,
//             width: 335,
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             decoration: BoxDecoration(
//                 color: Color(0XFF161616)
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   Text('About me', style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                     fontWeight: FontWeight.w400,
//                       fontFamily: 'Outfit-SemiBold'
//                   ),),
//                   SizedBox(height: 10,),
//                   Text(
//                     'Lorem Ipsum is simply dummy text of the\n'
//                         'printing and typesetting industry. Lorem\n'
//                         'Ipsum has been the industry\'s standard\n'
//                         'dummy text ever since the 1500s, when an\n'
//                         'unknown printer took a galley of type and\n'
//                         'scrambled it to make a type specimen\nbook.', style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 15,
//                     fontWeight: FontWeight.w300,
//                     fontFamily: 'Outfit-Regular'
//
//                   ),),
//
//
//
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 16),
//           Container(
//             height: 326,
//             width: 335,
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             decoration: BoxDecoration(
//                 borderRadius: const BorderRadius.only(
//                   bottomLeft: Radius.circular(8),
//                   bottomRight: Radius.circular(8),
//                 ),
//                 gradient: LinearGradient(colors: [
//                   AppColors.backgroundColor,
//                   AppColors.orangeColor02
//                 ]),
//                 border: Border.all(color: Color(0XFFFC6240),
//                 )
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 24),
//                 Row(
//                   children: [
//                     Container(
//                       height: 32,
//                       width: 112,
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(100),
//                           border: Border.all(
//                               color: Color(0XFFFC6240), width: 1),
//                           gradient: LinearGradient(colors: [
//                             AppColors.backgroundColor,
//                             AppColors.orangeColor02,
//                           ])
//                       ),
//                       child: Center(
//                         child: Text('Profile Complete', style: TextStyle(
//                             color: AppColors.greyColorAC,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w300,
//                           fontFamily: 'OutFit-Regular'
//                         ),),
//                       ),
//                     ),
//
//                     Spacer(),
//                     GradientUnderlineText(
//                         text: "Dismiss",
//                       textColor: Colors.white,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w300,
//                       fontFamily: 'Outfit-Regular',
//                     ),
//
//
//                   ],
//                 ),
//                 SizedBox(height: 4),
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child:  GradientText(
//                     text: '57%',
//                     textColor: Colors.white,
//                     fontSize: 32,
//                     fontWeight: FontWeight.w500,
//                     fontFamily: 'Outfit-Bold',
//                   ),
//
//                 ),
//                 SizedBox(height: 18,),
//                 Row(
//                   children: [
//                     Icon(Icons.circle_outlined, color: Colors.grey, size: 22,),
//                     SizedBox(width: 8),
//                     const Text(
//                       'Offer exclusive perks to your fans',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 12),
//                 Row(
//                   children: [
//                     Icon(Icons.circle_outlined, color: Colors.grey, size: 22,),
//                     SizedBox(width: 8),
//                     const Text(
//                       'Offer exclusive perks to your fans',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 12),
//                 Row(
//                   children: [
//                     Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
//                     SizedBox(width: 8),
//                     const Text(
//                       'Offer exclusive perks to your fans',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.white,
//                         fontFamily: 'Outfit-Regular',
//                         decoration: TextDecoration.lineThrough,
//                         decorationThickness: 2,
//                         decorationColor: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 8,),
//                 Row(
//                   children: [
//                     Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
//                     SizedBox(width: 8),
//                     const Text(
//                       'Offer exclusive perks to your fans',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.white,
//                         fontFamily: 'Outfit-Regular',
//                         decoration: TextDecoration.lineThrough,
//                         decorationThickness: 2,
//                         decorationColor: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 8,),
//                 Row(
//                   children: [
//                     Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
//                     SizedBox(width: 8),
//                     const Text(
//                       'Offer exclusive perks to your fans',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.white,
//                         fontFamily: 'Outfit-Regular',
//                         decoration: TextDecoration.lineThrough,
//                         decorationThickness: 2,
//                         decorationColor: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 8,),
//                 Row(
//                   children: [
//                     Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
//                     SizedBox(width: 8),
//                     const Text(
//                       'Profile picture',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.white,
//                         fontFamily: 'Outfit-Regular',
//                         decoration: TextDecoration.lineThrough,
//                         decorationThickness: 2,
//                         decorationColor: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//
//                 const SizedBox(height: 10),
//               ],
//             ),
//           ),
//           const SizedBox(height: 10),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10),
//             child: Row(
//               children: [
//                 Text(
//                   "Artist Coin  ",
//                   style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
//                 ),
//                 Text(
//                   " Exсlusives",
//                   style: TextStyle(fontSize: 22, color: Colors.white),
//                 ),
//
//                 Spacer(),
//                 Row(
//                   children: [
//                     Container(
//                       height: 32,
//                       width: 86,
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(100),
//                           border: Border.all(
//                               color: Color(0XFFFC6240), width: 1),
//                           gradient: LinearGradient(colors: [
//                             AppColors.backgroundColor,
//                             AppColors.orangeColor02,
//                           ])
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Text('Filters', style: TextStyle(
//                               color: AppColors.gradientColor40,
//                               fontSize: 12,
//                               fontWeight: FontWeight.w300
//                           ),),
//
//                           Icon(Icons.filter_list_rounded, color: Colors.deepOrange, size: 18,)
//                         ],
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 10),
//           SizedBox(
//             height: 450,
//             child: ListView.builder(
//               itemCount: 3,
//               physics: NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                         horizontal: 10, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: AppColors.backgroundColor,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Row(
//                       children: [
//                         Image.asset(
//                           AppImages.yellowGirl, scale: 4,),
//
//                         Padding(
//                           padding: const EdgeInsets.only(
//                               left: 10),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment
//                                 .start,
//                             children: [
//                               Text(
//                                   overflow: TextOverflow.ellipsis,
//                                   "Welcome to Horrorwood",
//                                   style: TextStyle(fontSize: 16,
//                                       color: Colors.white)),
//                               SizedBox(height: 8),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment
//                                     .spaceEvenly,
//                                 spacing: 8,
//                                 children: [
//                                   Text(
//                                       overflow: TextOverflow
//                                           .ellipsis,
//                                       "Liam carter",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Color(
//                                               0XFFCECECE))),
//                                   Image.asset(AppIcons.checkIcon,
//                                     scale: 4,),
//                                   Image.asset(
//                                     AppIcons.liamIcon, scale: 4,),
//
//                                 ],
//                               ),
//                               SizedBox(height: 12),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment
//                                     .spaceEvenly,
//                                 spacing: 8,
//                                 children: [
//                                   Icon(CupertinoIcons.play,
//                                       color: Color(0XFFACACAC),
//                                       size: 14),
//                                   Text(
//                                       overflow: TextOverflow
//                                           .ellipsis,
//                                       "03:43:02",
//                                       style: TextStyle(
//                                           fontSize: 10,
//                                           color: Color(
//                                               0XFFCECECE))),
//                                   Text(
//                                       overflow: TextOverflow
//                                           .ellipsis,
//                                       "|",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Color(
//                                               0XFFCECECE))),
//                                   Icon(Icons
//                                       .favorite_border_outlined,
//                                       color: Color(0XFFACACAC),
//                                       size: 14),
//                                   Text(
//                                       overflow: TextOverflow
//                                           .ellipsis,
//                                       "1569",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Color(
//                                               0XFFCECECE))),
//
//
//                                 ],
//                               ),
//                               SizedBox(height: 8),
//                               Container(
//                                 height: 32,
//                                 width: 112,
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius
//                                         .circular(100),
//                                     border: Border.all(
//                                         color: Color(0XFFFC6240),
//                                         width: 1),
//                                     gradient: LinearGradient(
//                                         colors: [
//                                           AppColors
//                                               .backgroundColor,
//                                           AppColors.orangeColor02,
//                                         ])
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     'Buy Coin', style: TextStyle(
//                                       color: AppColors
//                                           .gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300
//                                   ),),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//
//         ],
//       ),
//     );
//   }
// }
//
//
// class GradientSwitch extends StatefulWidget {
//   final bool value;
//   final Function(bool) onChanged;
//
//   const GradientSwitch({
//     super.key,
//     required this.value,
//     required this.onChanged,
//   });
//
//   @override
//   State<GradientSwitch> createState() => _GradientSwitchState();
// }
//
// class _GradientSwitchState extends State<GradientSwitch>
//     with SingleTickerProviderStateMixin {
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => widget.onChanged(!widget.value),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         width: 56,
//         height: 32,
//         padding: const EdgeInsets.all(3),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(40),
//           color: Color(0XFF460E02),
//           border: Border.all(color: Color(0XFFF0BD00))
//         ),
//         child: AnimatedAlign(
//           duration: const Duration(milliseconds: 250),
//           alignment: widget.value
//               ? Alignment.centerRight
//               : Alignment.centerLeft,
//           child: Container(
//             width: 26,
//             height: 26,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(colors: [
//                 Color(0XFFFC6240),
//                 Color(0XFFF0BD00),
//               ])
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// class GradientUnderlineText extends StatelessWidget {
//   final String text;
//   final double fontSize;
//   final String fontFamily;
//   final FontWeight fontWeight;
//   final Color textColor;
//
//
//   const GradientUnderlineText({super.key,
//     required this.text, required this.fontSize, required this.fontFamily,
//     required this.fontWeight, required this.textColor});
//
//   @override
//   Widget build(BuildContext context) {
//     final gradient = const LinearGradient(
//       colors: [
//         Color(0xFFFC6240),
//         Color(0xFFF0BD00),
//       ],
//     );
//
//     return Stack(
//       children: [
//         // Gradient Text
//         ShaderMask(
//           shaderCallback: (bounds) {
//             return gradient.createShader(
//               Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//             );
//           },
//           child: Text(
//             text,
//             style:  TextStyle(
//               // color: AppColors.gradientColor40,
//               fontSize: fontSize,
//               fontWeight: fontWeight,
//               // fontFamily: 'Outfit-Regular',
//               fontFamily: fontFamily,
//               color: textColor// required but ignored by ShaderMask
//             ),
//           ),
//         ),
//
//         // Gradient Underline
//         Positioned(
//           bottom: 0,
//           child: Container(
//             height: 1,
//             width: _textWidth(text, context),
//             decoration: BoxDecoration(
//               gradient: gradient,
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Calculate text width for perfect underline length
//   double _textWidth(String text, BuildContext context) {
//     final ts = TextStyle(fontSize: 22, fontWeight: FontWeight.bold);
//     final tp = TextPainter(
//       text: TextSpan(text: text, style: ts),
//       maxLines: 1,
//       textDirection: TextDirection.ltr,
//     )..layout();
//     return tp.width;
//   }
// }
//
//
// class GradientText extends StatelessWidget {
//   final String text;
//   final double fontSize;
//   final String fontFamily;
//   final FontWeight fontWeight;
//   final Color textColor;
//
//
//   const GradientText({super.key,
//     required this.text, required this.fontSize, required this.fontFamily,
//     required this.fontWeight, required this.textColor});
//
//   @override
//   Widget build(BuildContext context) {
//     final gradient = const LinearGradient(
//       colors: [
//         Color(0xFFFC6240),
//         Color(0xFFF0BD00),
//       ],
//     );
//
//     return Stack(
//       children: [
//         // Gradient Text
//         ShaderMask(
//           shaderCallback: (bounds) {
//             return gradient.createShader(
//               Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//             );
//           },
//           child: Text(
//             text,
//             style:  TextStyle(
//               // color: AppColors.gradientColor40,
//               fontSize: fontSize,
//               fontWeight: fontWeight,
//               // fontFamily: 'Outfit-Regular',
//               fontFamily: fontFamily,
//               color: textColor// required but ignored by ShaderMask
//             ),
//           ),
//         ),
//
//         // Gradient Underline
//
//       ],
//     );
//   }
//
//   // Calculate text width for perfect underline length
//   double _textWidth(String text, BuildContext context) {
//     final ts = TextStyle(fontSize: 22, fontWeight: FontWeight.bold);
//     final tp = TextPainter(
//       text: TextSpan(text: text, style: ts),
//       maxLines: 1,
//       textDirection: TextDirection.ltr,
//     )..layout();
//     return tp.width;
//   }
// }
//
//
// class GradientIcon extends StatelessWidget {
//   final IconData icon;
//   final double size;
//   final Gradient gradient;
//
//   const GradientIcon({
//     super.key,
//     required this.icon,
//     required this.size,
//     required this.gradient,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ShaderMask(
//       shaderCallback: (bounds) {
//         return gradient.createShader(
//           Rect.fromLTWH(0, 0, size, size),
//         );
//       },
//       blendMode: BlendMode.srcIn,
//       child: Icon(
//         icon,
//         size: size,
//         color: Colors.white, // required but ignored
//       ),
//     );
//   }
// }
//
//
// ///
//
//
