import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/artist_coins/started_artist_coin.dart';
import 'package:air_app/presentation/view/explore_screens/explore_screen.dart';
import 'package:air_app/presentation/view/signup_listener/signup_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/border_gradient.dart';

class ArtistsPageView extends StatefulWidget {
  const ArtistsPageView({super.key});

  @override
  State<ArtistsPageView> createState() => _ArtistsPageViewState();
}

class _ArtistsPageViewState extends State<ArtistsPageView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<Map<String, String>> songs = const [
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  ];

  final List<String> genres = [
    "Hip-Hop", "Indie", "Electronic", "Rap", "R&B & Soul", "Dance",
    "House", "Folk", "Experimental", "Ambient", "Techno", "Pop",
    "Indie", "Ambient", "Rap", "Dance & EDM", "R&B & Soul", "Rock",
    "Hip-Hop", "Indie", "Folk", "Ambient", "Techno",
  ];

  final List<String> listImages = [
    AppImages.yellowGirl,
    AppImages.boyImage,
    AppImages.tatooGirl,
  ];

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
        items:  [
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.homeInactiveIcon,
              width: 24,
              height: 24,
            ),
            activeIcon:  Image.asset(
              AppIcons.homeInactiveIcon, // Optional: use a different image when active
              width: 24,
              height: 24,
            ),
            label: "", // keep empty if you don't want text
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.folderColorIcon,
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

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Text('My',
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w300,
                              fontFamily: 'Outfit-Regular',
                              color: Color(0XFFACACAC))),
                      const SizedBox(width: 8),
                      const Text('Library',
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w300,
                              fontFamily: 'Outfit-Regular',
                              color: Color(0XFFFFFFFF))),
                      const Spacer(),
                      Image.asset(AppImages.tempAllContCard, scale: 4),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Image.asset(AppImages.tempLianaCard, scale: 4),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    spacing: 16,
                    children: [
                      Image.asset(AppIcons.blackPlayIcon, scale: 4),
                      Image.asset(AppIcons.shuffleIcon, scale: 4),
                      const Icon(Icons.add_circle_outline_rounded,
                          color: Colors.white, size: 28),
                      const Icon(Icons.arrow_circle_down_rounded,
                          color: Colors.white, size: 28),
                      const Icon(Icons.more_vert_outlined,
                          color: Colors.white, size: 28),
                      const Spacer(),
                      Image.asset(AppImages.tempFilterCard, scale: 4),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Center(
                  child: SizedBox(
                    height: 400,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 1,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Image.asset(
                            AppImages.horizontalScroll,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Text('More from  ',
                          style: TextStyle(
                              color: Color(0XFFACACAC),
                              fontWeight: FontWeight.w300,
                              fontFamily: 'Outfit-Regular',
                              fontSize: 22)),
                      const Text('Liana Celina carter',
                          style: TextStyle(
                              color: Color(0XFFFFFFFF),
                              fontWeight: FontWeight.w300,
                              fontFamily: 'Outfit-Regular',
                              fontSize: 22)),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // ✅ FIXED: horizontal list with FIXED card width
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    itemCount: 3,
                    scrollDirection: Axis.horizontal,
                    // padding: const EdgeInsets.only(left: 10),
                    itemBuilder: (context, index) {
                      bool isSelected = index == 1;
                      Color playButtonColor =
                      isSelected ? Colors.orange : Colors.grey;
                      Color heartIconColor =
                      isSelected ? Colors.red : const Color(0XFFACACAC);

                      return Container(
                        width: 128, //
                        margin: EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: isSelected
                              ? GradientBoxBorder(
                            width: 1,
                            gradient: const LinearGradient(
                              colors: [
                                Color(0XFFF0BD00),
                                Color(0XFFFC6240),
                              ],
                            ),
                          )
                              : null,
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  height: 120,
                                  width: 120,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    image: const DecorationImage(
                                      image: AssetImage(AppImages.girlImage),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Positioned(
                                    right: 4,
                                    bottom: 4,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: playButtonColor,
                                      ),
                                      padding: const EdgeInsets.all(6),
                                      child: const Icon(
                                        Icons.play_arrow,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            Column(
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Welcome to Horrorwood",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  "Liam Carter",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0XFFCECECE),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(CupertinoIcons.play,
                                        color: Color(0XFFACACAC), size: 14),
                                    const SizedBox(width: 4),
                                    const Text(
                                      "03:43:02",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Color(0XFFCECECE),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Text(
                                      "|",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0XFFCECECE),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(Icons.favorite,
                                        color: heartIconColor, size: 14),
                                    const SizedBox(width: 4),
                                    const Text(
                                      "1569",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0XFFCECECE),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Align(
                      alignment: Alignment.centerLeft,
                      child: Image.asset(AppIcons.seeAllIcon, scale: 3.7,)),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

///



