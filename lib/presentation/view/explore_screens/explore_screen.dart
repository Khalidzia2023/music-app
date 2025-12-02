import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:air_app/presentation/view/artist_coins/artist_coins.dart';
import 'package:air_app/presentation/view/artist_page/artist_page.dart';
import 'package:air_app/presentation/view/library_screen/library_screen.dart';
import 'package:air_app/presentation/view/library_screen/my_library.dart';
import 'package:air_app/presentation/view/profile_screen/profile_screen.dart';
import 'package:air_app/presentation/view/signup_listener/signup_listener.dart';
import 'package:air_app/presentation/view/wallet_screen/wallet_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../constant/app_colors.dart';
import '../explore_search/explore_search.dart';
import '../favourite_artists/favourite_artists.dart';
import '../new_release/new_release.dart';
import '../widgets/border_gradient.dart';
import '../widgets/gradient_text.dart';



class ExploreTabBarView extends StatefulWidget {
  const ExploreTabBarView({super.key});

  @override
  State<ExploreTabBarView> createState() => _ExploreTabBarViewState();
}

class _ExploreTabBarViewState extends State<ExploreTabBarView> {
  int _selectedIndex = 0;

  late Widget libraryScreen;

  @override
  void initState() {
    super.initState();
    libraryScreen = LibraryScreenView(onLibraryTap: _replaceLibraryScreen);
  }

  void _replaceLibraryScreen() {
    setState(() {
      libraryScreen = const MyLibraryScreenView();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      drawer: CustomDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Image.asset(AppIcons.appLogoIcon, scale: 4.4),
          const SizedBox(width: 80),
          Image.asset(AppIcons.searchIcon, scale: 4),
          const SizedBox(width: 10),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.homeInactiveIcon,
              width: 24,
              height: 24,
            ),
            activeIcon:  Image.asset(
              AppIcons.homeColorIcon, // Optional: use a different image when active
              width: 24,
              height: 24,
            ),
            label: "", // keep empty if you don't want text
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.folderInactiveIcon,
              width: 24,
              height: 24,
            ),
            activeIcon:  Image.asset(
              AppIcons.folderColorIcon, // Optional: use a different image when active
              width: 24,
              height: 24,
            ),
            label: "", // keep empty if you don't want text
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.userInactiveIcon,
              width: 24,
              height: 24,
            ),
            activeIcon:  Image.asset(
              AppIcons.userColoIcon, // Optional: use a different image when active
              width: 24,
              height: 24,
            ),
            label: "", // keep empty if you don't want text
          ),
        ],
      ),

      body: _selectedIndex == 0
          ? const ExploreScreenView()
          : _selectedIndex == 1
          ? libraryScreen
          : const ProfileScreenView(),
    );
  }
}

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // const DrawerHeader(
            //   decoration: BoxDecoration(
            //     color: Colors.black,
            //   ),
            //   child: Text(
            //     'Menu',
            //     style: TextStyle(color: Colors.white, fontSize: 24),
            //   ),
            // ),
            // _drawerItem(
            //   icon: Icons.account_balance_wallet_outlined,
            //   text: 'Wallet',
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const WalletScreenView()),
            //     );
            //   },
            // ),
            // _drawerItem(
            //   icon: Icons.person,
            //   text: 'Artist Page',
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const ArtistsPageView()),
            //     );
            //   },
            // ),
            // _drawerItem(
            //   icon: Icons.monetization_on_outlined,
            //   text: 'Artist Coins',
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const ArtistsCoinsView()),
            //     );
            //   },
            // ),

          ],
        ),
      ),
    );
  }
  // Helper drawer item widget
  Widget _drawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(text, style: const TextStyle(color: Colors.white)),
      onTap: onTap,
    );
  }
}

/// old one

// class _ExploreTabBarViewState extends State<ExploreTabBarView>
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
//
//   final List<Map<String, String>> songs = const [
//     {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
//     {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
//     {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
//     {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
//     {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
//   ];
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
//   final List<String> listImages = [
//     AppImages.hatGirl,
//     AppImages.micGirl,
//     AppImages.boldGirl,
//   ];
//
//   final List<String> listImages2 = [
//     AppImages.lipstickGirl,
//     AppImages.cutImage,
//   ];
//
//   final List<Widget> _screens = [
//     const ExploreScreenView(), // We'll extract the content to a separate widget
//     const LibraryScreenView(),
//     const ProfileScreenView(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       drawer: const Drawer(),
//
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
//
//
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
//             label: "",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.library_music_outlined),
//             activeIcon: Icon(Icons.library_music),
//             label: "",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             activeIcon: Icon(Icons.person),
//             label: "",
//           ),
//         ],
//       ),
//
//       body: _screens[_selectedIndex],
//     );
//   }
//
// }





class ExploreScreenView extends StatefulWidget {
  const ExploreScreenView({super.key});

  @override
  State<ExploreScreenView> createState() => _ExploreScreenViewState();
}

class _ExploreScreenViewState extends State<ExploreScreenView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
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

  final List<String> listImages = [
    AppImages.hatGirl,
    AppImages.micGirl,
    AppImages.boldGirl,
  ];

  final List<String> listImages2 = [
    AppImages.lipstickGirl,
    AppImages.cutImage,
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,


      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            // MUSIC / PODCAST SWITCH
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Music
                Container(
                  height: 50,
                  width: 167,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [

                        Color(0XFFF0BD00),
                        Color(0XFFFC6240),

                      ],
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppIcons.musicIcon,
                          color: Colors.black, scale: 3.6),
                      const SizedBox(width: 8),
                      Text(
                        'Music',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColor0A,
                        ),
                      ),
                    ],
                  ),
                ),

                // Podcast
                Container(
                  height: 50,
                  width: 167,
                  decoration: const BoxDecoration(
                    color: Color(0XFF161616),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppIcons.headPhoneIcon,
                          color: Colors.deepOrange, scale: 3.6),
                      const SizedBox(width: 8),
                      GradientText(text: 'PodCast', style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400
                      ),
                          gradient: LinearGradient(colors: [
                            Color(0XFFFC6240),
                            Color(0XFFF0BD00),

                          ])
                      ),

                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Explore Banner
            Container(
              height: 167,
              width: 335,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                image: DecorationImage(
                  image: AssetImage(AppImages.musicImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    'Explore Music',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Find the latest releases, trending tracks, and fan-favorite hits',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Search bar
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)
                      => ExploreSearchView() ));

                    },
                    child: Container(
                      width: 295,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(AppIcons.searchIcon, scale: 4),
                          const SizedBox(width: 10),
                          const Text(
                            'What do you want to listen to?',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Tabs with gradient only on selected
            TabBar(
              controller: _tabController,
              labelPadding: const EdgeInsets.symmetric(vertical: 12),
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              labelStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: const TextStyle(fontSize: 16),
              unselectedLabelColor: Colors.grey,
              tabs: [
                _buildTab("All", 0),
                _buildTab("Profiles", 1),
                _buildTab("Tracks", 2),
                _buildTab("Albums", 3),
                _buildTab("PlayLists", 4),
              ],
            ),

            // TabBarView
            Expanded  (
              child: TabBarView(
                controller: _tabController,
                children: [

                  // All contents here

                  AllTabHere(),

                  // Profiles content here
                  Center(
                    child: Text("Profiles Content Here",
                        style: TextStyle(fontSize: 22, color: Colors.white)),
                  ),
                  // Tracks content here
                  Center(
                    child: Text("Tracks Content Here",
                        style: TextStyle(fontSize: 22, color: Colors.white)),

                  ),
                  // Albums content here
                  Center(
                    child: Text("Albums Content Here",
                        style: TextStyle(fontSize: 22, color: Colors.white)),
                  ),
                  // Playlists content here
                  Center(
                    child: Text("Playlists Content Here",
                        style: TextStyle(fontSize: 22, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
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

        child: GradientText(text: text, style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w300,
          fontFamily: 'Outfit-Regular'
        ), gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
          Color(0XFFFC6240),
          Color(0XFFF0BD00),
        ])),
      );
    } else {
      return Text(
        text,
        style: const TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w600),

      );
    }
  }

}




class AllTabHere extends StatefulWidget {
  const AllTabHere({super.key});

  @override
  State<AllTabHere> createState() => _AllTabHereState();
}

class _AllTabHereState extends State<AllTabHere> {

  final List<String> listImages = [
    AppImages.hatGirl,
    AppImages.micGirl,
    AppImages.boldGirl,
  ];

  final List<String> listImages2 = [
    AppImages.lipstickGirl,
    AppImages.cutImage,
  ];
  // final List<Map<String, String>> songs = const [
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  //   {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  // ];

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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // filters & most relevant
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 10,
              children: [
                Container(
                  height: 32,
                  width: 112,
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
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly,
                    children: [
                      Text('Filters', style: TextStyle(
                          color: AppColors.gradientColor40,
                          fontSize: 12,
                          fontWeight: FontWeight.w300
                      ),),
                      Container(
                        height: 16,
                        width: 24,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                100),
                            gradient: LinearGradient(colors: [
                              AppColors.gradientColor40,
                              AppColors.gradientColorD00,
                            ])
                        ),
                        child: Center(
                          child: Text('10', style: TextStyle(
                              color: Color(0XFF0A0A0A),
                              fontSize: 10,
                              fontWeight: FontWeight.w600
                          ),),
                        ),
                      ),
                      Icon(Icons.filter_list_rounded,
                        color: Color(0XFFFC6240),)
                    ],
                  ),
                ),
                Container(
                  height: 32,
                  width: 112,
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
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly,
                    children: [
                      Text('Most relevant', style: TextStyle(
                          color: AppColors.gradientColor40,
                          fontSize: 12,
                          fontWeight: FontWeight.w300
                      ),),

                      Icon(Icons.keyboard_arrow_down_rounded,
                        color: Color(0XFFFC6240), size: 16,)
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),

            // Recently Played
            Row(
              children: [
                Text("Recently ",
                    style: TextStyle(
                        fontSize: 22, color: Color(0XFFACACAC))),
                Text(" Played",
                    style: TextStyle(
                        fontSize: 22, color: Colors.white)),
                Spacer(),
                Icon(CupertinoIcons.left_chevron,
                  color: Colors.grey, size: 14,),
                SizedBox(width: 8,),
                Icon(CupertinoIcons.right_chevron,
                  color: Colors.white, size: 14,),

              ],
            ),
            SizedBox(height: 20),

            // Welcome to Horrorwood container
            SizedBox(
              height: 220,
              child: ListView.builder(
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              image: DecorationImage(
                                  image: AssetImage(AppImages.girlImage))
                          ),
                        ),
                        SizedBox(
                          height: 80,
                          width: 120,
                          child: Column(
                            children: [
                              Text(
                                  overflow: TextOverflow.ellipsis,
                                  "Welcome to Horrorwood",
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.white)),
                              SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                      overflow: TextOverflow.ellipsis,
                                      "Liam carter",
                                      style: TextStyle(fontSize: 14,
                                          color: Color(0XFFCECECE))),
                                  Image.asset(AppIcons.checkIcon, scale: 4,),
                                  Image.asset(AppIcons.liamIcon, scale: 4,),

                                ],
                              ),
                              SizedBox(height: 6),
                              Row(
                                spacing: 4,
                                children: [
                                  Icon(CupertinoIcons.play,
                                      color: Color(0XFFACACAC), size: 14),
                                  Text(
                                      overflow: TextOverflow.ellipsis,
                                      "03:43:02",
                                      style: TextStyle(fontSize: 10,
                                          color: Color(0XFFCECECE))),
                                  Text(
                                      overflow: TextOverflow.ellipsis,
                                      "|",
                                      style: TextStyle(fontSize: 14,
                                          color: Color(0XFFCECECE))),
                                  Icon(Icons.favorite_border_outlined,
                                      color: Color(0XFFACACAC), size: 14),
                                  Text(
                                      overflow: TextOverflow.ellipsis,
                                      "1569",
                                      style: TextStyle(fontSize: 14,
                                          color: Color(0XFFCECECE))),


                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),




            // Playlists for You
            Row(
              children: [
                Text("Playlists For ",
                    style: TextStyle(
                        fontSize: 22, color: Color(0XFFACACAC))),
                Text("You",
                    style: TextStyle(
                        fontSize: 22, color: Colors.white)),
                Spacer(),
                Icon(CupertinoIcons.left_chevron,
                  color: Color(0XFFFC6240), size: 14,),
                SizedBox(width: 8,),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)
                    => NewReleaseView() ));
                  },
                  child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Color(0XFFFC6240))
                      ),
                      child: Icon(CupertinoIcons.right_chevron,
                        color: Color(0XFFFC6240), size: 14,)),
                ),

              ],
            ),
            SizedBox(height: 10),

            Container(
              height: 74,
              width: double.infinity,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.backgroundColor,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment
                    .center,
                children: [

                  /// Left Image
                  Image.asset(
                      AppImages.girlImage, height: 54,
                      width: 54),

                  SizedBox(width: 10),

                  /// Middle Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .start,
                      mainAxisAlignment: MainAxisAlignment
                          .center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.asset(
                              AppIcons.coinsIcon, height: 20),
                        ),
                        SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            'Mood for the day',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color(0XFFCECECE),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Right Icon
                  Image.asset(
                      AppIcons.playBtnIcon, height: 30,
                      width: 30),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 74,
              width: double.infinity,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.backgroundColor,
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0XFFA9432C),
                        Color(0XFF0A0A0A),
                        Color(0XFF0A0A0A),
                        Color(0XFF0A0A0A),

                      ]),
                  border: GradientBoxBorder(
                      width: 1,
                      gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0XFFF0BD00),
                            Color(0XFFFC6240),
                          ]))
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment
                    .center,
                children: [

                  /// Left Image
                  Image.asset(
                      AppImages.girlImage, height: 54,
                      width: 54),

                  SizedBox(width: 10),

                  /// Middle Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .start,
                      mainAxisAlignment: MainAxisAlignment
                          .center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.asset(
                              AppIcons.coinsIcon, height: 20),
                        ),
                        SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            'Mood for the day',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color(0XFFCECECE),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Right Icon
                  Image.asset(
                      AppIcons.playBtnIcon, height: 30,
                      width: 30),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 74,
              width: double.infinity,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.backgroundColor,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment
                    .center,
                children: [

                  /// Left Image
                  Image.asset(
                      AppImages.girlImage, height: 54,
                      width: 54),

                  SizedBox(width: 10),

                  /// Middle Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .start,
                      mainAxisAlignment: MainAxisAlignment
                          .center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.asset(
                              AppIcons.coinsIcon, height: 20),
                        ),
                        SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            'Mood for the day',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color(0XFFCECECE),
                                fontFamily: 'Outfit-Regular'
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Right Icon
                  Image.asset(
                      AppIcons.playBtnIcon, height: 30,
                      width: 30),
                ],
              ),
            ),

            // Artist Coin Exсlusives
            SizedBox(height: 10),
            Row(
              children: [
                Text("Artist Coin  ",
                    style: TextStyle(
                        fontSize: 22, color: Color(0XFFACACAC),
                        fontFamily: 'Outfit-Regular'
                    )),
                Text("Exсlusives",
                    style: TextStyle(
                        fontSize: 22, color: Colors.white,
                        fontFamily: 'Outfit-Regular'
                    )),
                Spacer(),
                Icon(CupertinoIcons.left_chevron,
                  color: Color(0XFFFC6240), size: 14,),
                SizedBox(width: 8,),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)
                    => FavouriteArtistsView() ));
                  },
                  child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Color(0XFFFC6240))
                      ),
                      child: Icon(CupertinoIcons.right_chevron,
                        color: Color(0XFFFC6240), size: 14,)),
                ),

              ],
            ),
            SizedBox(height: 10),

            Padding(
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
                      AppImages.yellowGirl, scale: 4,),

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
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
            ),
            Padding(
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
                      AppImages.boyImage, scale: 4,),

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
            ),
            Padding(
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
                      AppImages.tatooGirl, scale: 4,),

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
            ),

            SizedBox(height: 10),
            Row(
              children: [
                Text("Explore ",
                    style: TextStyle(
                        fontSize: 22, color: Color(0XFFACACAC),
                        fontFamily: 'Outfit-Regular'
                    )),
                Text("More",
                  style: TextStyle(
                      fontSize: 22, color: Colors.white,
                      fontFamily: 'Outfit-Regular'
                  ),

                ),
              ],
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: genres.map((g) => _chip(g)).toList(),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text("Label ",
                    style: TextStyle(
                      fontSize: 22, color: Color(0XFFACACAC),
                      fontFamily: 'Outfit-Regular',
                    )),
                Text(" Spotlight",
                    style: TextStyle(
                      fontSize: 22, color: Colors.white,
                      fontFamily: 'Outfit-Regular',
                    )),
                Spacer(),
                Icon(CupertinoIcons.left_chevron,
                  color: Color(0XFFFC6240), size: 14,),
                SizedBox(width: 8,),
                Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0XFFFC6240))
                    ),
                    child: Icon(CupertinoIcons.right_chevron,
                      color: Color(0XFFFC6240), size: 14,)),


              ],
            ),



            // pic container
            SizedBox(
              height: 180,
              // set a fixed height for horizontal ListView
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                physics: AlwaysScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    // spacing between items
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .start,
                      children: [
                        Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage(listImages[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Text("Dim Mak", style: TextStyle(
                                fontSize: 14,
                                color: Colors.white)),
                            SizedBox(width: 4),
                            Image.asset(
                                AppIcons.checkIcon, scale: 4),
                            Image.asset(
                                AppIcons.liamIcon, scale: 4),
                          ],
                        ),
                        Text("@DimMakRecords", style: TextStyle(
                            fontSize: 14, color: Colors.white)),
                        Text("1.36K Followers", style: TextStyle(
                            fontSize: 14, color: Colors.white)),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 180,
              // set a fixed height for horizontal ListView
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                physics: AlwaysScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Container(
                      height: 180,
                      width: 300,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImages.lipstickGirl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text("Trading ",
                    style: TextStyle(
                        fontSize: 22, color: Color(0XFFACACAC),
                        fontFamily: 'Outfit-Regular'
                    )),
                Text(" Playlist",
                    style: TextStyle(
                        fontSize: 22, color: Colors.white,
                        fontFamily: 'Outfit-Regular'
                    )),
                Spacer(),
                Icon(CupertinoIcons.left_chevron,
                  color: Color(0XFFFC6240), size: 14,),
                SizedBox(width: 8,),
                Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0XFFFC6240))
                    ),
                    child: Icon(CupertinoIcons.right_chevron,
                      color: Color(0XFFFC6240), size: 14,)),


              ],
            ),
            SizedBox(height: 10),

            Container(
              width: 345,
              height: 540,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0XFF161616)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Column(
                  children: [

                    // welcome to horrorword
                    Row(
                      spacing: 12 ,
                      children: [

                        Column(
                          // crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(AppIcons.medalIcon, scale: 3.4,),
                            SizedBox(height: 8,),
                            Image.asset(AppIcons.oneIcon, scale: 3.4,),

                          ],
                        ),

                        Container(
                          height: 72,
                          width: 72,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              image: DecorationImage(
                                  image: AssetImage(AppImages.girlImage))
                          ),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                overflow: TextOverflow.ellipsis,
                                "Welcome to Horrorwood",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                    fontFamily: 'Outfit-Regular'
                                )),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              spacing: 8,
                              children: [
                                Text(
                                    overflow: TextOverflow.ellipsis,
                                    "Liam carter",
                                    style: TextStyle(fontSize: 14,
                                        color: Color(0XFFCECECE))),
                                Image.asset(AppIcons.checkIcon, scale: 4,),
                                Image.asset(AppIcons.liamIcon, scale: 4,),

                              ],
                            ),
                            SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .spaceEvenly,
                              spacing: 8,
                              children: [
                                Icon(CupertinoIcons.play,
                                    color: Color(0XFFACACAC), size: 14),
                                Text(
                                    overflow: TextOverflow.ellipsis,
                                    "03:43:02",
                                    style: TextStyle(fontSize: 10,
                                        color: Color(0XFFCECECE))),
                                Text(
                                    overflow: TextOverflow.ellipsis,
                                    "|",
                                    style: TextStyle(fontSize: 14,
                                        color: Color(0XFFCECECE))),
                                Icon(Icons.favorite_border_outlined,
                                    color: Color(0XFFACACAC), size: 14),
                                Text(
                                    overflow: TextOverflow.ellipsis,
                                    "1569",
                                    style: TextStyle(fontSize: 14,
                                        color: Color(0XFFCECECE))),


                              ],
                            ),
                          ],
                        ),
                      ],
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text('1', style: TextStyle(color: Color(0XFFACACAC)),),
                      title: Text('Girls that dance', style: TextStyle(color: Colors.white),),
                      subtitle: Text('by Liam carter ', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('3:26', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                          SizedBox(width: 20,)
                        ],
                      ),
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text('2', style: TextStyle(color: Color(0XFFACACAC)),),
                      title: Text('Girls that dance', style: TextStyle(color: Colors.white),),
                      subtitle: Text('by Liam carter ', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('3:26', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                          SizedBox(width: 20,)
                        ],
                      ),
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text('3', style: TextStyle(color:Color(0XFFACACAC)),),
                      title: Text('Girls that dance', style: TextStyle(color: Colors.white),),
                      subtitle: Text('by Liam carter ', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('3:26', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                          SizedBox(width: 20,)
                        ],
                      ),
                    ),


                    Stack(
                      children: [

                        ListTile(
                          // contentPadding: EdgeInsets.zero,
                          leading: Image.asset(AppIcons.onlyPlayIcon, scale: 3.6,),
                          title: Text('Girls that dance', style: TextStyle(color: Colors.white),),
                          subtitle: Text('by Liam carter ', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('3:26', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                              Icon(Icons.more_vert_rounded, color: Colors.white, size: 20)
                            ],
                          ),
                        ),

                      ],
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text('4', style: TextStyle(color: Color(0XFFACACAC)),),
                      title: Text('Girls that dance', style: TextStyle(color: Colors.white),),
                      subtitle: Text('by Liam carter ', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('3:26', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                          SizedBox(width: 20,)
                        ],
                      ),
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text('5', style: TextStyle(color: Color(0XFFACACAC)),),
                      title: Text('Girls that dance', style: TextStyle(color: Colors.white),),
                      subtitle: Text('by Liam carter ', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('3:26', style: TextStyle(color: Color(0XFFCECECE), fontSize: 12, fontWeight: FontWeight.w300),),
                          SizedBox(width: 20,)
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text("Explore ",
                    style: TextStyle(
                        fontSize: 22, color: Color(0XFFACACAC),
                        fontFamily: 'Outfit-Regular'
                    )),
                Text("By Mood",
                    style: TextStyle(
                        fontSize: 22, color: Colors.white,
                        fontFamily: 'Outfit-Regular'
                    )),
              ],
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: genres.map((g) => _colorChips(g)).toList(),
            ),
            SizedBox(height: 10),
            SizedBox(height: 20),


          ],
        ),
      ),
    );
  }


  Widget _chip(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0XFF161616),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0XFF403E3E)),
      ),
      child: Text(
        title,
        style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: 'Outfit-Regular'
        ),
      ),
    );
  }

  Widget _colorChips(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0XFF161616),
        borderRadius: BorderRadius.circular(30),
        border: GradientBoxBorder(
            width: 1,
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0XFFF0BD00),
                  Color(0XFFFC6240),

                ])),
      ),
      child: GradientText(text: title, style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ), gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0XFFF0BD00),
            Color(0XFFFC6240),

          ])),

    );
  }
}
