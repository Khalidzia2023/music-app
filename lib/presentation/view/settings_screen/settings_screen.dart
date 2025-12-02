// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../constant/app_assets.dart';
// import '../../constant/app_colors.dart';
//
// class SettingsScreenView extends StatefulWidget {
//   const SettingsScreenView({super.key});
//
//   @override
//   State<SettingsScreenView> createState() => _SettingsScreenViewState();
// }
//
// class _SettingsScreenViewState extends State<SettingsScreenView>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   int _selectedIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 5, vsync: this);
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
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
//           Row(
//             children: [
//               Text(
//                 "My ",
//                 style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
//               ),
//               Text(
//                 " Profile",
//                 style: TextStyle(fontSize: 22, color: Colors.white),
//               ),
//               Spacer(),
//               Icon(CupertinoIcons.left_chevron, color: Colors.grey, size: 14),
//               SizedBox(width: 8),
//               Icon(CupertinoIcons.right_chevron, color: Colors.white, size: 14),
//             ],
//           ),
//
//           // Tabs with gradient only on selected
//           TabBar(
//             controller: _tabController,
//             labelPadding: const EdgeInsets.symmetric(vertical: 16),
//             indicatorColor: Colors.transparent,
//             dividerColor: Colors.transparent,
//             labelStyle: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//             unselectedLabelStyle: const TextStyle(fontSize: 16),
//             unselectedLabelColor: Colors.grey,
//             tabs: [
//               _buildTab("Personal date", 0),
//               _buildTab("Settings", 1),
//               _buildTab("Messages", 2),
//               _buildTab("Rewards", 3),
//             ],
//           ),
//
//           // TabBarView
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 // All contents here
//                 SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Center(
//                         child: Container(
//                           width: 325,
//                           height: 540,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                             color: Color(0XFF161616),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 16,
//                               vertical: 10,
//                             ),
//                             child: Column(
//                               children: [
//                                 // welcome to horrorword
//                                 Row(
//                                   spacing: 12,
//                                   children: [
//                                     Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Image.asset(
//                                           AppIcons.medalIcon,
//                                           scale: 4,
//                                         ),
//                                         SizedBox(height: 8),
//                                         Image.asset(
//                                           AppIcons.medalIcon,
//                                           scale: 4,
//                                         ),
//                                       ],
//                                     ),
//
//                                     Container(
//                                       height: 72,
//                                       width: 72,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(4),
//                                         image: DecorationImage(
//                                           image: AssetImage(
//                                             AppImages.girlImage,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//
//                                     Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "Welcome to Horrorwood",
//                                           style: TextStyle(
//                                             fontSize: 16,
//                                             fontWeight: FontWeight.w500,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                         SizedBox(height: 10),
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceEvenly,
//                                           spacing: 8,
//                                           children: [
//                                             Text(
//                                               overflow: TextOverflow.ellipsis,
//                                               "Liam carter",
//                                               style: TextStyle(
//                                                 fontSize: 14,
//                                                 color: Color(0XFFCECECE),
//                                               ),
//                                             ),
//                                             Image.asset(
//                                               AppIcons.checkIcon,
//                                               scale: 4,
//                                             ),
//                                             Image.asset(
//                                               AppIcons.liamIcon,
//                                               scale: 4,
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(height: 14),
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceEvenly,
//                                           spacing: 8,
//                                           children: [
//                                             Icon(
//                                               CupertinoIcons.play,
//                                               color: Color(0XFFACACAC),
//                                               size: 14,
//                                             ),
//                                             Text(
//                                               overflow: TextOverflow.ellipsis,
//                                               "03:43:02",
//                                               style: TextStyle(
//                                                 fontSize: 10,
//                                                 color: Color(0XFFCECECE),
//                                               ),
//                                             ),
//                                             Text(
//                                               overflow: TextOverflow.ellipsis,
//                                               "|",
//                                               style: TextStyle(
//                                                 fontSize: 14,
//                                                 color: Color(0XFFCECECE),
//                                               ),
//                                             ),
//                                             Icon(
//                                               Icons.favorite_border_outlined,
//                                               color: Color(0XFFACACAC),
//                                               size: 14,
//                                             ),
//                                             Text(
//                                               overflow: TextOverflow.ellipsis,
//                                               "1569",
//                                               style: TextStyle(
//                                                 fontSize: 14,
//                                                 color: Color(0XFFCECECE),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//
//                                 ListTile(
//                                   contentPadding: EdgeInsets.zero,
//                                   leading: Text(
//                                     '1',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   title: Text(
//                                     'Girls that dance',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   subtitle: Text('by Liam carter '),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text('3:26'),
//                                       SizedBox(width: 20),
//                                     ],
//                                   ),
//                                 ),
//
//                                 ListTile(
//                                   contentPadding: EdgeInsets.zero,
//                                   leading: Text(
//                                     '2',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   title: Text(
//                                     'Girls that dance',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   subtitle: Text('by Liam carter '),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text('3:26'),
//                                       SizedBox(width: 20),
//                                     ],
//                                   ),
//                                 ),
//
//                                 ListTile(
//                                   contentPadding: EdgeInsets.zero,
//                                   leading: Text(
//                                     '3',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   title: Text(
//                                     'Girls that dance',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   subtitle: Text('by Liam carter '),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text('3:26'),
//                                       SizedBox(width: 20),
//                                     ],
//                                   ),
//                                 ),
//
//                                 Stack(
//                                   children: [
//                                     ListTile(
//                                       contentPadding: EdgeInsets.zero,
//                                       leading: Image.asset(
//                                         AppIcons.onlyPlayIcon,
//                                         scale: 3.6,
//                                       ),
//                                       title: Text(
//                                         'Girls that dance',
//                                         style: TextStyle(color: Colors.white),
//                                       ),
//                                       subtitle: Text('by Liam carter '),
//                                       trailing: Expanded(
//                                         child: Row(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             Text('3:26'),
//                                             Icon(
//                                               Icons.more_vert_rounded,
//                                               color: Colors.white,
//                                               size: 20,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 ListTile(
//                                   contentPadding: EdgeInsets.zero,
//                                   leading: Text(
//                                     '4',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   title: Text(
//                                     'Girls that dance',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   subtitle: Text('by Liam carter '),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text('3:26'),
//                                       SizedBox(width: 20),
//                                     ],
//                                   ),
//                                 ),
//
//                                 ListTile(
//                                   contentPadding: EdgeInsets.zero,
//                                   leading: Text(
//                                     '5',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   title: Text(
//                                     'Girls that dance',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                   subtitle: Text('by Liam carter '),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text('3:26'),
//                                       SizedBox(width: 20),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // Profiles content here
//                 SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20),
//                       // filters & most relevant
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           spacing: 10,
//                           children: [
//                             Container(
//                               height: 42,
//                               width: 170,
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Icon(Icons.lock, color: Color(0XFFFC6240)),
//                                   Text(
//                                     'Change password',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//                                 ],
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
//                                     MainAxisAlignment.spaceEvenly,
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
//                       SizedBox(height: 20),
//                       Row(
//                         children: [
//                           Text(
//                             "Settings  ",
//                             style: TextStyle(
//                               fontSize: 22,
//                               color: Color(0XFFACACAC),
//                             ),
//                           ),
//                           Text(
//                             " General",
//                             style: TextStyle(fontSize: 22, color: Colors.white),
//                           ),
//                         ],
//                       ),
//                       // Welcome to Horrorwood container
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
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Container(
//                               height: 43,
//                               width: 174,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(100),
//                                 color: Color(0XFFFC6240),
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   'Get The App',
//                                   style: TextStyle(
//                                     color: AppColors.primaryColor0A,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w400,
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
//                               ),
//                             ),
//                             SizedBox(height: 10),
//                             Text(
//                               textAlign: TextAlign.center,
//                               'Lets you review songs you’ve\nlistened to on AIR.',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0XFFCECECE),
//                               ),
//                             ),
//                             SizedBox(height: 10),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               spacing: 10,
//                               children: [
//                                 Container(
//                                   height: 42,
//                                   width: 210,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(100),
//                                     border: Border.all(
//                                       color: Color(0XFFFC6240),
//                                       width: 1,
//                                     ),
//                                     gradient: LinearGradient(
//                                       colors: [
//                                         AppColors.backgroundColor,
//                                         AppColors.orangeColor02,
//                                       ],
//                                     ),
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       Text(
//                                         'View Listening History',
//                                         style: TextStyle(
//                                           color: AppColors.gradientColor40,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w300,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10),
//
//                       Row(
//                         children: [
//                           Text(
//                             "Account ",
//                             style: TextStyle(
//                               fontSize: 22,
//                               color: Color(0XFFACACAC),
//                             ),
//                           ),
//                           Text(
//                             " Managament",
//                             style: TextStyle(fontSize: 22, color: Colors.white),
//                           ),
//                         ],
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
//                       Row(
//                         children: [
//                           Text(
//                             "Payments ",
//                             style: TextStyle(
//                               fontSize: 22,
//                               color: Color(0XFFACACAC),
//                             ),
//                           ),
//                           Text(
//                             " Settings",
//                             style: TextStyle(fontSize: 22, color: Colors.white),
//                           ),
//                         ],
//                       ),
//
//                       Container(
//                         width: 340,
//                         height: 154,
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
//                               ),
//                             ),
//
//                             Text(
//                               'Automatically send USDC earned on Audius\nto an external Solana wallet.',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0XFFCECECE),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Center(
//                               child: Container(
//                                 height: 42,
//                                 width: 207,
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
//                                 child: Center(
//                                   child: Text(
//                                     'Update Payout Wallet',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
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
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20),
//                       // filters & most relevant
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           spacing: 10,
//                           children: [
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Filters',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//                                   Container(
//                                     height: 16,
//                                     width: 24,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(100),
//                                       gradient: LinearGradient(
//                                         colors: [
//                                           AppColors.gradientColor40,
//                                           AppColors.gradientColorD00,
//                                         ],
//                                       ),
//                                     ),
//                                     child: Center(
//                                       child: Text(
//                                         '10',
//                                         style: TextStyle(
//                                           color: Color(0XFF0A0A0A),
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   Icon(
//                                     Icons.filter_list_rounded,
//                                     color: Color(0XFFFC6240),
//                                   ),
//                                 ],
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Most relevant',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//
//                                   Icon(
//                                     Icons.keyboard_arrow_down_rounded,
//                                     color: Color(0XFFFC6240),
//                                     size: 16,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//                 // Albums content here
//                 SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20),
//                       // filters & most relevant
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           spacing: 10,
//                           children: [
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Filters',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//                                   Container(
//                                     height: 16,
//                                     width: 24,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(100),
//                                       gradient: LinearGradient(
//                                         colors: [
//                                           AppColors.gradientColor40,
//                                           AppColors.gradientColorD00,
//                                         ],
//                                       ),
//                                     ),
//                                     child: Center(
//                                       child: Text(
//                                         '10',
//                                         style: TextStyle(
//                                           color: Color(0XFF0A0A0A),
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   Icon(
//                                     Icons.filter_list_rounded,
//                                     color: Color(0XFFFC6240),
//                                   ),
//                                 ],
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Most relevant',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//
//                                   Icon(
//                                     Icons.keyboard_arrow_down_rounded,
//                                     color: Color(0XFFFC6240),
//                                     size: 16,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         spacing: 14,
//                         children: [
//                           Column(
//                             children: [
//                               Container(
//                                 height: 152,
//                                 width: 152,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(4),
//                                   image: DecorationImage(
//                                     image: AssetImage(AppImages.girlImage),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 80,
//                                 width: 120,
//                                 child: Column(
//                                   children: [
//                                     Text(
//                                       overflow: TextOverflow.ellipsis,
//                                       "Welcome to Horrorwood",
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "Liam carter",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Icon(
//                                           CupertinoIcons.play,
//                                           color: Color(0XFFACACAC),
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "03:43:02",
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "|",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                         Icon(
//                                           Icons.favorite_border_outlined,
//                                           color: Color(0XFFACACAC),
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "1569",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Container(
//                             height: 233,
//                             width: 162,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(4),
//                               color: Color(0XFFA9432C),
//                               border: Border.all(color: Colors.amber),
//                             ),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   height: 40,
//                                   width: 40,
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: Colors.deepOrange,
//                                   ),
//                                   child: Icon(Icons.add, color: Colors.black),
//                                 ),
//                                 Text(
//                                   'Create New Playlists',
//                                   style: TextStyle(color: Colors.black),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 20),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         spacing: 14,
//                         children: [
//                           Column(
//                             children: [
//                               Container(
//                                 height: 152,
//                                 width: 152,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(4),
//                                   image: DecorationImage(
//                                     image: AssetImage(AppImages.girlImage),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 80,
//                                 width: 120,
//                                 child: Column(
//                                   children: [
//                                     Text(
//                                       overflow: TextOverflow.ellipsis,
//                                       "Welcome to Horrorwood",
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "Liam carter",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Icon(
//                                           CupertinoIcons.play,
//                                           color: Color(0XFFACACAC),
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "03:43:02",
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "|",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                         Icon(
//                                           Icons.favorite_border_outlined,
//                                           color: Color(0XFFACACAC),
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "1569",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Column(
//                             children: [
//                               Container(
//                                 height: 152,
//                                 width: 152,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(4),
//                                   image: DecorationImage(
//                                     image: AssetImage(AppImages.girlImage),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 80,
//                                 width: 120,
//                                 child: Column(
//                                   children: [
//                                     Text(
//                                       overflow: TextOverflow.ellipsis,
//                                       "Welcome to Horrorwood",
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "Liam carter",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Icon(
//                                           CupertinoIcons.play,
//                                           color: Color(0XFFACACAC),
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "03:43:02",
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "|",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                         Icon(
//                                           Icons.favorite_border_outlined,
//                                           color: Color(0XFFACACAC),
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           overflow: TextOverflow.ellipsis,
//                                           "1569",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             color: Color(0XFFCECECE),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Playlists content here
//                 SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20),
//                       // filters & most relevant
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           spacing: 10,
//                           children: [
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Filters',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//                                   Container(
//                                     height: 16,
//                                     width: 24,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(100),
//                                       gradient: LinearGradient(
//                                         colors: [
//                                           AppColors.gradientColor40,
//                                           AppColors.gradientColorD00,
//                                         ],
//                                       ),
//                                     ),
//                                     child: Center(
//                                       child: Text(
//                                         '10',
//                                         style: TextStyle(
//                                           color: Color(0XFF0A0A0A),
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   Icon(
//                                     Icons.filter_list_rounded,
//                                     color: Color(0XFFFC6240),
//                                   ),
//                                 ],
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
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   Text(
//                                     'Most relevant',
//                                     style: TextStyle(
//                                       color: AppColors.gradientColor40,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w300,
//                                     ),
//                                   ),
//
//                                   Icon(
//                                     Icons.keyboard_arrow_down_rounded,
//                                     color: Color(0XFFFC6240),
//                                     size: 16,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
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
//         child: Text(text, style: const TextStyle(color: Colors.white)),
//       );
//     } else {
//       return Text(text, style: const TextStyle(color: Colors.grey));
//     }
//   }
// }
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
//         width: 60,
//         height: 32,
//         padding: const EdgeInsets.all(3),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(40),
//           gradient: LinearGradient(
//             colors: widget.value
//                 ? [Colors.orange, Colors.redAccent]
//                 : [Colors.yellow.shade700, Colors.orange.shade900],
//           ),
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
//               color: Colors.white,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
