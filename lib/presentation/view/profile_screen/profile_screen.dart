import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/explore_screens/explore_menu.dart';
import 'package:air_app/presentation/view/password_screens/change_password.dart';
import 'package:air_app/presentation/view/profile_screen/edit_profile.dart';
import 'package:air_app/presentation/view/signup_listener/temp_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';
import '../artist_coins/started_artist_coin.dart';
import '../explore_screens/explore_screen.dart';
import '../messages_screens/tempCameron_card.dart';
import '../reward_screen/reward_screen.dart';

class ProfileScreenView extends StatefulWidget {
  const ProfileScreenView({super.key});

  @override
  State<ProfileScreenView> createState() => _ProfileScreenViewState();
}

class _ProfileScreenViewState extends State<ProfileScreenView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Rebuild to update gradient on selected tab
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  //
  // final List<Map<String, String>> songs = const [
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  // ];

  // final List<String> genres = [
  //   "Hip-Hop", "Indie", "Electronic",
  //   "Rap", "R&B & Soul", "Dance",
  //   "House", "Folk", "Experimental",
  //   "Ambient", "Techno", "Pop",
  //   "Indie", "Ambient", "Rap",
  //   "Dance & EDM", "R&B & Soul",
  //   "Rock", "Hip-Hop", "Indie",
  //   "Folk", "Ambient", "Techno",
  // ];

  final List<String> image = [
    AppImages.yellowGirl,
    AppImages.boyImage,
    AppImages.tatooGirl
  ];

  bool isOn = false;

  bool showPrimary = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Text(
                      "My ",
                      style: TextStyle(fontSize: 22, color: Color(0XFFACACAC),
                          fontFamily: 'Outfit-Regular'
                      ),
                    ),
                    Text(
                      " Profile",
                      style: TextStyle(fontSize: 22, color: Colors.white,
                          fontFamily: 'Outfit-Regular'
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Tabs with gradient only on selected
              TabBar(
                controller: _tabController,
                labelPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(fontSize: 16),
                unselectedLabelColor: Colors.grey,
                tabs: [
                  _buildTab("Personal date", 0),
                  _buildTab("Settings", 1),
                  _buildTab("Messages", 2),
                  _buildTab("Rewards", 3),
                ],
              ),

              // TabBarView
              Expanded  (
                child: TabBarView(
                  controller: _tabController,
                  children: [

                    // All contents here

                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // filters & most relevant
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            spacing: 10,
                            children: [

                              Image.asset(AppImages.tempShareBtnCard, scale: 4,),

                              GestureDetector(
                                onTap: (){
                                  Navigator.push(
                                      context, MaterialPageRoute(builder:
                                      (context) => EditProfileScreenView()));
                                },
                                child: Image.asset(AppImages.tempEditBtnCard, scale: 4,),
                              ),
                            ],
                          ),
                          SizedBox(height: 22),

                          // Container(
                          //   height: 226,
                          //   width: 335,
                          //   padding: const EdgeInsets.symmetric(horizontal: 20),
                          //   decoration: BoxDecoration(
                          //       borderRadius: const BorderRadius.only(
                          //         bottomLeft: Radius.circular(8),
                          //         bottomRight: Radius.circular(8),
                          //       ),
                          //       gradient: LinearGradient(colors: [
                          //         AppColors.backgroundColor,
                          //         AppColors.orangeColor02
                          //       ]),
                          //       border: Border.all(color: Color(0XFFFC6240), )
                          //   ),
                          //   child: Column(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     crossAxisAlignment: CrossAxisAlignment.center,
                          //     children: [
                          //     
                          //       ListTile(
                          //         leading: CircleAvatar(
                          //           child: Image.asset(AppImages.hatGirl, scale: 4,),
                          //         ),
                          //         title: Text('Jane Cooper', style: TextStyle(
                          //           color: Colors.white,
                          //           fontSize: 20,
                          //           fontWeight: FontWeight.w400,
                          //
                          //         ),),
                          //         subtitle: Column(
                          //           children: [
                          //             Text('dolores.chambers@example.com', style: TextStyle(
                          //               color: Color(0XFFFC6240),
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //            
                          //             ),),
                          //
                          //           ],
                          //         ),
                          //       ),
                          //       Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         spacing: 14,
                          //         children: [
                          //           Image.asset(AppIcons.facebookIcon, scale: 4,),
                          //           Image.asset(AppIcons.instaIcon, scale: 4,),
                          //           Image.asset(AppIcons.whatsappIcon, scale: 4,),
                          //           Image.asset(AppIcons.facebookIcon, scale: 4,),
                          //         ],
                          //       ),
                          //       SizedBox(height: 20),
                          //       Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         spacing: 12,
                          //         children: [
                          //           Container(
                          //             width: 84,
                          //             height: 52,
                          //             decoration: BoxDecoration(
                          //               gradient: LinearGradient(colors: [
                          //                 AppColors.backgroundColor,
                          //                 AppColors.orangeColor02
                          //               ]),
                          //               borderRadius: BorderRadius.circular(8),
                          //               border: Border.all(color: Color(0XFFFC6240))
                          //             ),
                          //             child: Column(
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 Text('3', style: TextStyle(color: Colors.white),),
                          //                 Text('Playlists', style: TextStyle(color: Color(0XFFFC6240)),),
                          //
                          //               ],
                          //             ),
                          //           ),
                          //           Container(
                          //             width: 84,
                          //             height: 52,
                          //             decoration: BoxDecoration(
                          //                 gradient: LinearGradient(colors: [
                          //                   AppColors.backgroundColor,
                          //                   AppColors.orangeColor02
                          //                 ]),
                          //                 borderRadius: BorderRadius.circular(8),
                          //                 border: Border.all(color: Color(0XFFFC6240))
                          //             ),
                          //             child: Column(
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 Text('3', style: TextStyle(color: Colors.white),),
                          //                 Text('Playlists', style: TextStyle(color: Color(0XFFFC6240)),),
                          //
                          //               ],
                          //             ),
                          //           ),
                          //           Container(
                          //             width: 84,
                          //             height: 52,
                          //             decoration: BoxDecoration(
                          //                 gradient: LinearGradient(colors: [
                          //                   AppColors.backgroundColor,
                          //                   AppColors.orangeColor02
                          //                 ]),
                          //                 borderRadius: BorderRadius.circular(8),
                          //                 border: Border.all(color: Color(0XFFFC6240))
                          //             ),
                          //             child: Column(
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 Text('3', style: TextStyle(color: Colors.white),),
                          //                 Text('Playlists', style: TextStyle(color: Color(0XFFFC6240)),),
                          //
                          //               ],
                          //             ),
                          //           ),
                          //         ],
                          //       )
                          //     ],
                          //   ),
                          // ),
                          Image.asset(AppImages.tempJaneCard, scale: 4,),

                          SizedBox(height: 16),
                          // Container(
                          //   height: 226,
                          //   width: 335,
                          //   padding: const EdgeInsets.symmetric(horizontal: 20),
                          //   decoration: BoxDecoration(
                          //       borderRadius: const BorderRadius.only(
                          //         bottomLeft: Radius.circular(8),
                          //         bottomRight: Radius.circular(8),
                          //       ),
                          //       // gradient: LinearGradient(colors: [
                          //       //   AppColors.backgroundColor,
                          //       //   AppColors.orangeColor02
                          //       // ]),
                          //     // color: Color(0XFF161616)
                          //     color: Colors.grey
                          //       // border: Border.all(color: Color(0XFFFC6240), )
                          //   ),
                          //   child: Column(
                          //     mainAxisAlignment: MainAxisAlignment.start,
                          //     crossAxisAlignment: CrossAxisAlignment.start,
                          //     children: [
                          //
                          //       Text('Jane Cooper', style: TextStyle(
                          //         color: Colors.white,
                          //         fontSize: 20,
                          //         fontWeight: FontWeight.w400,
                          //
                          //       ),),
                          //       Text(
                          //           'Lorem Ipsum is simply dummy text of the\n'
                          //           'printing and typesetting industry. Lorem\n'
                          //           'Ipsum has been the industry\'s standard\n'
                          //               'dummy text ever since the 1500s, when an\n'
                          //               'unknown printer took a galley of type and\n'
                          //               'scrambled it to make a type specimen\nbook.', style: TextStyle(
                          //         color: Colors.white,
                          //         fontSize: 14,
                          //         fontWeight: FontWeight.w400,
                          //
                          //       ),),
                          //
                          //
                          //
                          //     ],
                          //   ),
                          // ),
                          Image.asset(AppImages.tempAboutCard, scale: 4,),
                          SizedBox(height: 16),
                          Image.asset(AppImages.tempFifty7Card, scale: 4,),
                          SizedBox(height: 16),
                          // Container(
                          //   height: 326,
                          //   width: 335,
                          //   padding: const EdgeInsets.symmetric(horizontal: 20),
                          //   decoration: BoxDecoration(
                          //       borderRadius: const BorderRadius.only(
                          //         bottomLeft: Radius.circular(8),
                          //         bottomRight: Radius.circular(8),
                          //       ),
                          //       gradient: LinearGradient(colors: [
                          //         AppColors.backgroundColor,
                          //         AppColors.orangeColor02
                          //       ]),
                          //       border: Border.all(color: Color(0XFFFC6240),
                          //       )
                          //   ),
                          //   child: Column(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     crossAxisAlignment: CrossAxisAlignment.center,
                          //     children: [
                          //
                          //       Row(
                          //         children: [
                          //           Container(
                          //             height: 32,
                          //             width: 112,
                          //             decoration: BoxDecoration(
                          //                 borderRadius: BorderRadius.circular(100),
                          //                 border: Border.all(
                          //                     color: Color(0XFFFC6240), width: 1),
                          //                 gradient: LinearGradient(colors: [
                          //                   AppColors.backgroundColor,
                          //                   AppColors.orangeColor02,
                          //                 ])
                          //             ),
                          //             child: Center(
                          //               child: Text('Profile Complete', style: TextStyle(
                          //                   color: AppColors.gradientColor40,
                          //                   fontSize: 12,
                          //                   fontWeight: FontWeight.w300
                          //               ),),
                          //             ),
                          //           ),
                          //           Spacer(),
                          //           Text('Dismiss', style: TextStyle(
                          //               color: AppColors.gradientColor40,
                          //               fontSize: 12,
                          //               fontWeight: FontWeight.w300
                          //           ),),
                          //         ],
                          //       ),
                          //
                          //       Text('57%', style: TextStyle(
                          //           color: AppColors.gradientColor40,
                          //           fontSize: 32,
                          //           fontWeight: FontWeight.w500
                          //       ),),
                          //
                          //       Row(
                          //         children: [
                          //           Icon(Icons.circle_outlined, color: Colors.grey, size: 22,),
                          //           SizedBox(width: 8),
                          //           const Text(
                          //             'Offer exclusive perks to your fans',
                          //             style: TextStyle(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.white,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       SizedBox(height: 8,),
                          //       Row(
                          //         children: [
                          //           Icon(Icons.circle_outlined, color: Colors.grey, size: 22,),
                          //           SizedBox(width: 8),
                          //           const Text(
                          //             'Offer exclusive perks to your fans',
                          //             style: TextStyle(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.white,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       SizedBox(height: 8,),
                          //       Row(
                          //         children: [
                          //           Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          //           SizedBox(width: 8),
                          //           const Text(
                          //             'Offer exclusive perks to your fans',
                          //             style: TextStyle(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.white,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       SizedBox(height: 8,),
                          //       Row(
                          //         children: [
                          //           Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          //           SizedBox(width: 8),
                          //           const Text(
                          //             'Offer exclusive perks to your fans',
                          //             style: TextStyle(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.white,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       SizedBox(height: 8,),
                          //       Row(
                          //         children: [
                          //           Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          //           SizedBox(width: 8),
                          //           const Text(
                          //             'Offer exclusive perks to your fans',
                          //             style: TextStyle(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.white,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       SizedBox(height: 8,),
                          //       Row(
                          //         children: [
                          //           Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          //           SizedBox(width: 8),
                          //           const Text(
                          //             'Profile picture',
                          //             style: TextStyle(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.white,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       SizedBox(height: 20),
                          //
                          //       const SizedBox(height: 10),
                          //     ],
                          //   ),
                          // ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "Artist Coin  ",
                                style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
                              ),
                              Text(
                                " Exсlusives",
                                style: TextStyle(fontSize: 22, color: Colors.white),
                              ),

                              Spacer(),
                              Row(
                                children: [
                                  Container(
                                    height: 32,
                                    width: 86,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        border: Border.all(
                                            color: Color(0XFFFC6240), width: 1),
                                        gradient: LinearGradient(colors: [
                                          AppColors.backgroundColor,
                                          AppColors.orangeColor02,
                                        ])
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text('Filters', style: TextStyle(
                                            color: AppColors.gradientColor40,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w300
                                        ),),

                                        Icon(Icons.filter_list_rounded, color: Colors.deepOrange, size: 18,)
                                      ],
                                    ),
                                  ),

                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SizedBox(height: 20,),
                          SizedBox(
                            height: 450,
                            child: ListView.builder(
                              itemCount: 3,
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: AppColors.backgroundColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          image[index], scale: 4,),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment
                                                .start,
                                            children: [
                                              Text(
                                                  overflow: TextOverflow.ellipsis,
                                                  "Welcome to Horrorwood",
                                                  style: TextStyle(fontSize: 16,
                                                      color: Colors.white)),
                                              SizedBox(height: 8),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .spaceEvenly,
                                                spacing: 8,
                                                children: [
                                                  Text(
                                                      overflow: TextOverflow
                                                          .ellipsis,
                                                      "Liam carter",
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: Color(
                                                              0XFFCECECE))),
                                                  Image.asset(AppIcons.checkIcon,
                                                    scale: 4,),
                                                  Image.asset(
                                                    AppIcons.liamIcon, scale: 4,),

                                                ],
                                              ),
                                              SizedBox(height: 12),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .spaceEvenly,
                                                spacing: 8,
                                                children: [
                                                  Icon(CupertinoIcons.play,
                                                      color: Color(0XFFACACAC),
                                                      size: 14),
                                                  Text(
                                                      overflow: TextOverflow
                                                          .ellipsis,
                                                      "03:43:02",
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          color: Color(
                                                              0XFFCECECE))),
                                                  Text(
                                                      overflow: TextOverflow
                                                          .ellipsis,
                                                      "|",
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: Color(
                                                              0XFFCECECE))),
                                                  Icon(Icons
                                                      .favorite_border_outlined,
                                                      color: Color(0XFFACACAC),
                                                      size: 14),
                                                  Text(
                                                      overflow: TextOverflow
                                                          .ellipsis,
                                                      "1569",
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: Color(
                                                              0XFFCECECE))),


                                                ],
                                              ),
                                              SizedBox(height: 8),
                                              Container(
                                                height: 32,
                                                width: 112,
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius
                                                        .circular(100),
                                                    border: Border.all(
                                                        color: Color(0XFFFC6240),
                                                        width: 1),
                                                    gradient: LinearGradient(
                                                        colors: [
                                                          AppColors
                                                              .backgroundColor,
                                                          AppColors.orangeColor02,
                                                        ])
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    'Buy Coin', style: TextStyle(
                                                      color: AppColors
                                                          .gradientColor40,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w300
                                                  ),),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),


                        ],
                      ),
                    ),

                    // Profiles content here
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 10),
                          // filters & most relevant
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              spacing: 10,
                              children: [
                                // Container(
                                //   height: 42,
                                //   width: 170,
                                //   decoration: BoxDecoration(
                                //     borderRadius: BorderRadius.circular(100),
                                //     border: Border.all(
                                //       color: Color(0XFFFC6240),
                                //       width: 1,
                                //     ),
                                //     gradient: LinearGradient(
                                //       colors: [
                                //         AppColors.backgroundColor,
                                //         AppColors.orangeColor02,
                                //       ],
                                //     ),
                                //   ),
                                //   child: Row(
                                //     mainAxisAlignment:
                                //     MainAxisAlignment.spaceEvenly,
                                //     children: [
                                //      Image.asset(AppIcons.lockIcon, scale: 4,),
                                //       // GradientText(
                                //       //   text: 'Change password',
                                //       //   fontFamily: 'Outfit-Regular',
                                //       //   fontWeight: FontWeight.w300,
                                //       //   fontSize: 14,
                                //       //   textColor: Line,
                                //       // ),
                                //       Text(
                                //         'Change password',
                                //         style: TextStyle(
                                //           color: AppColors.gradientColor40,
                                //           fontSize: 12,
                                //           fontWeight: FontWeight.w300,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),

                                GestureDetector(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordView()));
                                    },
                                    child: Image.asset(AppImages.tempPassCard, scale: 4,)),
                                Spacer(),
                                Image.asset(AppImages.tempSignOutCard, scale: 4,),

                                // Container(
                                //   height: 42,
                                //   width: 112,
                                //   decoration: BoxDecoration(
                                //     borderRadius: BorderRadius.circular(100),
                                //     border: Border.all(
                                //       color: Color(0XFFFC6240),
                                //       width: 1,
                                //     ),
                                //     gradient: LinearGradient(
                                //       colors: [
                                //         AppColors.backgroundColor,
                                //         AppColors.orangeColor02,
                                //       ],
                                //     ),
                                //   ),
                                //   child: Row(
                                //     mainAxisAlignment:
                                //     MainAxisAlignment.spaceEvenly,
                                //     children: [
                                //       Text(
                                //         'Sign out',
                                //         style: TextStyle(
                                //           color: AppColors.gradientColor40,
                                //           fontSize: 12,
                                //           fontWeight: FontWeight.w300,
                                //         ),
                                //       ),
                                //
                                //       Icon(
                                //         Icons.logout,
                                //         color: Color(0XFFFC6240),
                                //         size: 16,
                                //       ),
                                //     ],
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "Settings ",
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Color(0XFFACACAC),
                                ),
                              ),
                              Text(
                                "General",
                                style: TextStyle(fontSize: 22, color: Colors.white),
                              ),
                            ],
                          ),
                          // Welcome to Horrorwood container
                          SizedBox(height: 14),
                          Container(
                            width: 340,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.backgroundColor,
                            ),

                            child: ListTile(
                              title: Text(
                                'Inbox Settings',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0XFFFFFFFF),
                                ),
                              ),
                              subtitle: Text(
                                'Configure who is able to send\nmessages to your inbox.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0XFFCECECE),
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(AppImages.allProfilesImg, scale: 4),
                                  SizedBox(width: 10),
                                  Icon(
                                    CupertinoIcons.right_chevron,
                                    color: Colors.deepOrange,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 14),
                          Container(
                            width: 340,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.backgroundColor,
                            ),

                            child: ListTile(
                              title: Text(
                                'Comments Settings',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0XFFFFFFFF),
                                ),
                              ),
                              subtitle: Text(
                                'Prevent certain users from commenting on your tracks.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0XFFCECECE),
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(AppImages.twoProfilesImg, scale: 4),
                                  SizedBox(width: 10),
                                  Icon(
                                    CupertinoIcons.right_chevron,
                                    color: Colors.deepOrange,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 14),
                          Container(
                            width: 340,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.backgroundColor,
                            ),

                            child: ListTile(
                              title: Text(
                                'Configure Notifications',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0XFFFFFFFF),
                                ),
                              ),
                              subtitle: Text(
                                'Allow receiving all types of\nNotifications,',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0XFFCECECE),
                                ),
                              ),
                              trailing: Image.asset(AppImages.tempToogleCard, scale: 4,),
                              // trailing: GradientSwitch(
                              //   value: isOn,
                              //   onChanged: (val) {
                              //     setState(() {
                              //       isOn = val;
                              //     });
                              //   },
                              // ),
                            ),
                          ),
                          SizedBox(height: 10),
                          // image container
                          // Container(
                          //   width: 340,
                          //   height: 200,
                          //   decoration: BoxDecoration(
                          //     borderRadius: BorderRadius.circular(8),
                          //     gradient: LinearGradient(
                          //       colors: [
                          //         AppColors.backgroundColor,
                          //         AppColors.orangeColor02,
                          //       ],
                          //     ),
                          //   ),
                          //
                          //   child: Column(
                          //     children: [
                          //       SizedBox(height: 30),
                          //       Text(
                          //         'Download the Desktop App',
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontSize: 20,
                          //           fontWeight: FontWeight.w400,
                          //         ),
                          //       ),
                          //       SizedBox(height: 10),
                          //       Text(
                          //         textAlign: TextAlign.center,
                          //         ' Suggests downloading the AIR\nApp.',
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontSize: 14,
                          //           fontWeight: FontWeight.w400,
                          //         ),
                          //       ),
                          //       SizedBox(height: 20),
                          //       Container(
                          //         height: 43,
                          //         width: 174,
                          //         decoration: BoxDecoration(
                          //           borderRadius: BorderRadius.circular(100),
                          //           color: Color(0XFFFC6240),
                          //         ),
                          //         child: Center(
                          //           child: Text(
                          //             'Get The App',
                          //             style: TextStyle(
                          //               color: AppColors.primaryColor0A,
                          //               fontSize: 16,
                          //               fontWeight: FontWeight.w400,
                          //             ),
                          //           ),
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          SizedBox(height: 10),

                          Image.asset(AppImages.tempDesktopCard, scale: 4,),

                          SizedBox(height: 10),
                          Container(
                            width: 340,
                            height: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.backgroundColor,
                            ),

                            child: Column(
                              children: [
                                SizedBox(height: 40),
                                Text(
                                  'Listening History',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Color(0XFFFFFFFF),
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Outfit-Regular'
                                  ),
                                ),

                                SizedBox(height: 10),
                                Text(
                                  textAlign: TextAlign.center,
                                  'Lets you review songs you’ve\nlistened to on AIR.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0XFFCECECE),
                                  ),
                                ),
                                SizedBox(height: 10),
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.center,
                                //   spacing: 10,
                                //   children: [
                                //     Container(
                                //       height: 42,
                                //       width: 210,
                                //       decoration: BoxDecoration(
                                //         borderRadius: BorderRadius.circular(100),
                                //         border: Border.all(
                                //           color: Color(0XFFFC6240),
                                //           width: 1,
                                //         ),
                                //         gradient: LinearGradient(
                                //           colors: [
                                //             AppColors.backgroundColor,
                                //             AppColors.orangeColor02,
                                //           ],
                                //         ),
                                //       ),
                                //       child: Row(
                                //         mainAxisAlignment:
                                //         MainAxisAlignment.spaceEvenly,
                                //         children: [
                                //           Text(
                                //             'View Listening History',
                                //             style: TextStyle(
                                //               color: AppColors.gradientColor40,
                                //               fontSize: 12,
                                //               fontWeight: FontWeight.w300,
                                //             ),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //   ],
                                // ),

                                Image.asset(AppImages.tempHistoryBtnCard, scale: 4,),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),

                          Row(
                            children: [
                              Text(
                                "Account ",
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Color(0XFFACACAC),
                                ),
                              ),
                              Text(
                                " Managament",
                                style: TextStyle(fontSize: 22, color: Colors.white),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Container(
                            width: 340,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.backgroundColor,
                            ),

                            child: ListTile(
                              title: Text(
                                'Accounts managing you',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0XFFFFFFFF),
                                ),
                              ),
                              subtitle: Text(
                                'Invite other AIR users to make\nchanges to your account on your\nbehalf.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0XFFCECECE),
                                ),
                              ),
                              trailing: Icon(
                                CupertinoIcons.right_chevron,
                                color: Colors.deepOrange,
                                size: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            width: 340,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.backgroundColor,
                            ),

                            child: ListTile(
                              title: Text(
                                'Accounts managing you',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0XFFFFFFFF),
                                ),
                              ),
                              subtitle: Text(
                                'Invite other AIR users to make\nchanges to your account on your\nbehalf.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0XFFCECECE),
                                ),
                              ),
                              trailing: Icon(
                                CupertinoIcons.right_chevron,
                                color: Colors.deepOrange,
                                size: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "Payments ",
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Color(0XFFACACAC),
                                ),
                              ),
                              Text(
                                " Settings",
                                style: TextStyle(fontSize: 22, color: Colors.white),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Image.asset(AppImages.tempWalletCard, scale: 4,),
                          // Container(
                          //   width: 340,
                          //   height: 154,
                          //   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          //   decoration: BoxDecoration(
                          //     borderRadius: BorderRadius.circular(8),
                          //     color: AppColors.backgroundColor,
                          //   ),
                          //
                          //   child: Column(
                          //     crossAxisAlignment: CrossAxisAlignment.start,
                          //     children: [
                          //
                          //       Text(
                          //         'Payout Wallet',
                          //         style: TextStyle(
                          //           fontSize: 18,
                          //           color: Color(0XFFFFFFFF),
                          //         ),
                          //       ),
                          //
                          //       Text(
                          //         'Automatically send USDC earned on Audius\nto an external Solana wallet.',
                          //         style: TextStyle(
                          //           fontSize: 12,
                          //           color: Color(0XFFCECECE),
                          //         ),
                          //       ),
                          //       SizedBox(height: 20),
                          //       Center(
                          //         child: Container(
                          //           height: 42,
                          //           width: 207,
                          //           decoration: BoxDecoration(
                          //             borderRadius: BorderRadius.circular(100),
                          //             border: Border.all(
                          //               color: Color(0XFFFC6240),
                          //               width: 1,
                          //             ),
                          //             gradient: LinearGradient(
                          //               colors: [
                          //                 AppColors.backgroundColor,
                          //                 AppColors.orangeColor02,
                          //               ],
                          //             ),
                          //           ),
                          //           child: Center(
                          //             child: Text(
                          //               'Update Payout Wallet',
                          //               style: TextStyle(
                          //                 color: AppColors.gradientColor40,
                          //                 fontSize: 12,
                          //                 fontWeight: FontWeight.w300,
                          //               ),
                          //             ),
                          //           ),
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                    // Tracks content here

                    ///
                    /// previous code here
                    ///
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       Icon(Icons.search, color: Colors.deepOrange,),
                    //       SizedBox(width: 16,),
                    //       Text('Search', style: TextStyle(
                    //           color: Colors.white,
                    //           fontWeight: FontWeight.w400,
                    //           fontSize: 18
                    //       ),)
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: 10,),
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundImage: AssetImage(AppImages.hatGirl),
                    //       ),
                    //       SizedBox(width: 16,),
                    //       Expanded(
                    //         child: ListTile(
                    //           title:  Row(
                    //             children: [
                    //               Text('Cameron Williamson', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 18
                    //               ),),
                    //               Spacer(),
                    //               Text('13:25', style: TextStyle(
                    //                   color: Color(0XFFCECECE),
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //             ],
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //               Spacer(),
                    //               CircleAvatar(
                    //                 radius: 12,
                    //                 child: Text('+'),)
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: 10,),
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundImage: AssetImage(AppImages.hatGirl),
                    //       ),
                    //       SizedBox(width: 16,),
                    //       Expanded(
                    //         child: ListTile(
                    //           title:  Row(
                    //             children: [
                    //               Text('Cameron Williamson', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 18
                    //               ),),
                    //               Spacer(),
                    //               Text('13:25', style: TextStyle(
                    //                   color: Color(0XFFCECECE),
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //             ],
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //               Spacer(),
                    //               CircleAvatar(
                    //                 radius: 12,
                    //                 child: Text('+'),)
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: 10,),
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundImage: AssetImage(AppImages.hatGirl),
                    //       ),
                    //       SizedBox(width: 16,),
                    //       Expanded(
                    //         child: ListTile(
                    //           title:  Row(
                    //             children: [
                    //               Text('Cameron Williamson', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 18
                    //               ),),
                    //               Spacer(),
                    //               Text('13:25', style: TextStyle(
                    //                   color: Color(0XFFCECECE),
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //             ],
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //               Spacer(),
                    //               CircleAvatar(
                    //                 radius: 12,
                    //                 child: Text('+'),)
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: 10,),
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundImage: AssetImage(AppImages.hatGirl),
                    //       ),
                    //       SizedBox(width: 16,),
                    //       Expanded(
                    //         child: ListTile(
                    //           title:  Row(
                    //             children: [
                    //               Text('Cameron Williamson', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 18
                    //               ),),
                    //               Spacer(),
                    //               Text('13:25', style: TextStyle(
                    //                   color: Color(0XFFCECECE),
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //             ],
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //               Spacer(),
                    //               CircleAvatar(
                    //                 radius: 12,
                    //                 child: Text('+'),)
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: 10,),
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundImage: AssetImage(AppImages.hatGirl),
                    //       ),
                    //       SizedBox(width: 16,),
                    //       Expanded(
                    //         child: ListTile(
                    //           title:  Row(
                    //             children: [
                    //               Text('Cameron Williamson', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 18
                    //               ),),
                    //               Spacer(),
                    //               Text('13:25', style: TextStyle(
                    //                   color: Color(0XFFCECECE),
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //             ],
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //               Spacer(),
                    //               CircleAvatar(
                    //                 radius: 12,
                    //                 child: Text('+'),)
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: 10,),
                    // Container(
                    //   height: 104,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //       color: AppColors.backgroundColor
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundImage: AssetImage(AppImages.hatGirl),
                    //       ),
                    //       SizedBox(width: 16,),
                    //       Expanded(
                    //         child: ListTile(
                    //           title:  Row(
                    //             children: [
                    //               Text('Cameron Williamson', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 18
                    //               ),),
                    //               Spacer(),
                    //               Text('13:25', style: TextStyle(
                    //                   color: Color(0XFFCECECE),
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //             ],
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Text('Lorem Ipsum is simply dummy text of the\nprinting and typesetting... ', style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontWeight: FontWeight.w400,
                    //                   fontSize: 12
                    //               ),),
                    //               Spacer(),
                    //               CircleAvatar(
                    //                 radius: 12,
                    //                 child: Text('+'),)
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    showPrimary ? _buildPrimary() : _buildSecondary(),

                    // Albums content here
                    SingleChildScrollView(
                      child: Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //
                            // Container(
                            //   height: 178,
                            //   width: 340,
                            //   padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                            //   decoration: BoxDecoration(
                            //     color: AppColors.backgroundColor,
                            //     borderRadius: BorderRadius.circular(8),
                            //   ),
                            //   child: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Row(
                            //         children: [
                            //           Image.asset(AppIcons.getPaidIcon, scale: 4,),
                            //           Spacer(),
                            //           Container(
                            //             height: 28,
                            //             width: 54,
                            //             decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(100),
                            //                 border: Border.all(color: Colors.deepOrange)
                            //             ),
                            //             child: Center(
                            //               child: Text('New', style: TextStyle(
                            //                   color: Colors.deepOrange,
                            //                   fontWeight: FontWeight.w400,
                            //                   fontSize: 18
                            //               ),),
                            //             ),
                            //           )
                            //         ],
                            //       ),
                            //       SizedBox(height: 20,),
                            //       Text('Remix Contest Winner', style: TextStyle(fontSize: 18, color: Colors.white),),
                            //       SizedBox(height: 10,),
                            //       Text('Win a remix contest hosted by a verified artist, and you may earn a reward!', style: TextStyle(fontSize: 14, color: Colors.white),),
                            //     ],
                            //   ),
                            // ),
                            // SizedBox(height: 10,),
                            // Container(
                            //   height: 178,
                            //   width: 340,
                            //   padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                            //   decoration: BoxDecoration(
                            //     color: AppColors.backgroundColor,
                            //     borderRadius: BorderRadius.circular(8),
                            //   ),
                            //   child: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Row(
                            //         children: [
                            //           Image.asset(AppIcons.getPaidIcon, scale: 4,),                                  Spacer(),
                            //           Container(
                            //             height: 28,
                            //             width: 54,
                            //             decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(100),
                            //                 border: Border.all(color: Colors.deepOrange)
                            //             ),
                            //             child: Center(
                            //               child: Text('New', style: TextStyle(
                            //                   color: Colors.deepOrange,
                            //                   fontWeight: FontWeight.w400,
                            //                   fontSize: 18
                            //               ),),
                            //             ),
                            //           )
                            //         ],
                            //       ),
                            //       SizedBox(height: 20,),
                            //       Text('Tastemaker', style: TextStyle(fontSize: 18, color: Colors.white),),
                            //       SizedBox(height: 10,),
                            //       Text('Discover and interact with a new track before it hits trending to earn an \$AUDIO reward.', style: TextStyle(fontSize: 14, color: Colors.white),),
                            //     ],
                            //   ),
                            // ),
                            // SizedBox(height: 10,),
                            // Container(
                            //   height: 178,
                            //   width: 340,
                            //   padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                            //   decoration: BoxDecoration(
                            //     color: AppColors.backgroundColor,
                            //     borderRadius: BorderRadius.circular(8),
                            //   ),
                            //   child: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Row(
                            //         children: [
                            //           Image.asset(AppIcons.getPaidIcon, scale: 4,),                                  Spacer(),
                            //           Container(
                            //             height: 28,
                            //             width: 54,
                            //             decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(100),
                            //                 border: Border.all(color: Colors.deepOrange)
                            //             ),
                            //             child: Center(
                            //               child: Text('New', style: TextStyle(
                            //                   color: Colors.deepOrange,
                            //                   fontWeight: FontWeight.w400,
                            //                   fontSize: 18
                            //               ),),
                            //             ),
                            //           )
                            //         ],
                            //       ),
                            //       SizedBox(height: 20,),
                            //       Text('Remix Contest Winner', style: TextStyle(fontSize: 18, color: Colors.white),),
                            //       SizedBox(height: 10,),
                            //       Text('Win a remix contest hosted by a verified artist, and you may earn a reward!', style: TextStyle(fontSize: 14, color: Colors.white),),
                            //     ],
                            //   ),
                            // ),
                            
                            // 
                            Image.asset(AppImages.tempAllRemixCard, scale: 4.2,),





                          ],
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
    );
  }

  ///
  // ---------------------------- PRIMARY ---------------------------- //
  Widget _buildPrimary() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Image.asset(AppImages.tempNothingMsg, scale: 4),
          SizedBox(height: 20,),
          GestureDetector(
              onTap: () {
                /// Switch to secondary UI
                setState(() {
                  showPrimary = false;
                });
              },
              child: Image.asset(AppImages.tempConversationMsg, scale: 4)),
        ],
      ),
    );
  }

  // ---------------------------- SECONDARY ---------------------------- //
  Widget _buildSecondary() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          SizedBox(height: 10),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SearchMsgView()));
            },
            child: Container(
              height: 90,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0XFF161616),
              ),
              child: Row(
                spacing: 20,
                children: [
                  SizedBox(width: 12),
                  Image.asset(AppIcons.searchColorIcon, scale: 4,),
                  Text('Search', style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Outfit-Regular',
                    color: Colors.white
                  ),)
                ],
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (context) => TempCameronCardView()));
            },
            child: Image.asset(AppImages.tempVerticalScrollMsg, scale: 4),
          ),

        ],
      ),
    );
  }


  // Helper method to build tab with conditional gradient
  Widget _buildTab(String text, int index) {
    bool isSelected = _tabController.index == index;

    if (isSelected) {
      return ShaderMask(
        shaderCallback: (bounds) =>
            const LinearGradient(
              colors: [Color(0XFFFC6240), Color(0XFFF0BD00)],
            ).createShader(bounds),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w300, fontFamily: 'Outfit-Regular'),
        ),
      );
    } else {
      return Text(
        text,
        style: const TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300,  fontFamily: 'Outfit-Regular'),
      );
    }
  }
}


class SearchMsgView extends StatefulWidget {
  const SearchMsgView({super.key});

  @override
  State<SearchMsgView> createState() => _SearchMsgViewState();
}

class _SearchMsgViewState extends State<SearchMsgView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppImages.blurImage), fit: BoxFit.fill),
        ),
        child: Center(
          child: Container(
            height: 415,
            width: 335,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.backgroundColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: 12,),
                  Text('New message', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),),
                  SizedBox(height: 12,),
                  Container(
                    width: 295,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Colors.white,
                    ),
                    child: Row(

                      children: [
                        const SizedBox(width: 16),
                        Image.asset(AppIcons.searchIcon, scale: 4,),
                        const SizedBox(width: 10),
                        const Text(
                          'Search User',
                          style: TextStyle(color: Color(0XFF0A0A0A),
                              fontSize: 14, fontWeight: FontWeight.w400,
                            fontFamily: 'Outfit-Regular'
                          ),

                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Image.asset(AppImages.tempSearchFrndBox, scale: 4,),



                  SizedBox(height: 24),
                  GestureDetector(
                    // onTap:(){
                    //   Navigator.push(context, MaterialPageRoute(builder: (context) => LogoutScreenView()));
                    // },
                    child: Container(
                      height: 43,
                      width: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        gradient: LinearGradient(colors: [
                          AppColors.gradientColorD00,
                          AppColors.gradientColor40
                        ]),
                      ),
                      child: Center(child: Text('Search',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,
                            color: AppColors.primaryColor0A,
                          fontFamily: 'Outfit-Regular'
                        ),)),
                    ),
                  ),
                  SizedBox(height: 12,),
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ExploreTabBarView()));
                    },
                    child: Align(
                        alignment: Alignment.center,
                        child: Text('Cancel', style: TextStyle(color: Color(0XFFFC6240), fontSize: 16, fontWeight: FontWeight.w300),)),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
