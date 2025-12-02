import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/explore_screens/explore_screen.dart';
import 'package:air_app/presentation/view/signup_listener/signup_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../artist_page/artist_page.dart';
import '../widgets/border_gradient.dart';
import '../widgets/gradient_text.dart';

class StartedArtistsCoinsView extends StatefulWidget {
  const StartedArtistsCoinsView({super.key});

  @override
  State<StartedArtistsCoinsView> createState() => _StartedArtistsCoinsViewState();
}

class _StartedArtistsCoinsViewState extends State<StartedArtistsCoinsView>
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


  final List<Map<String, String>> songs = const [
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
    {"title": "Girls That Dance", "artist": "BY LIAM CARTER", "duration": "3:26"},
  ];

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
                SizedBox(height: 20),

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
                        'Create Your Artist Coins!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Create your own artist coins for yourself and\nothers',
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
                          => ArtistsPageView()));
                        },
                        child: Container(
                          width: 168,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0XFFF0BD00),
                                  Color(0XFFF0BD00),

                                  Color(0XFFFC6240),
                                  Color(0XFFFC6240),

                                ]),

                          ),
                          child:  Center(
                            child: Text(
                              'Get Started',
                              style: TextStyle(color: Colors.black54, fontSize: 16,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // launch container
                Container(
                  height: 307,
                  width: 335,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                      gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0XFF460E02),
                            Color(0XFF460E02),
                            Color(0XFF161616),
                          ]),
                      border: Border(
                        bottom: BorderSide(color: Color(0XFFFC6240), width: 2),
                        left: BorderSide(color: Color(0XFFFC6240), width: 1),
                        right: BorderSide(color: Color(0XFFFC6240), width: 1),
                        // top:  BorderSide(color: Color(0XFF000000), width: 1),
                      )
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 22),
                      Text(
                        'How to Get Ready?',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Go through this checklist to prepare\nfor launch.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          SizedBox(width: 8),
                          const Text(
                            'Install your wallet (Phantom, MetaMask,\netc.) on this browser & device.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          SizedBox(width: 8),
                          const Text(
                            'Have a little SOL (~.03) ready\nto cover setup costs.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          SizedBox(width: 8),
                          const Text(
                            'Add funds to your wallet if you plan\nto buy your Artist Coin early.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [

                          const Text(
                            'New to wallets? ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                  Stack(
                    children: [
                      GradientText(
                        text: 'Learn More',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                          fontFamily: 'Outfit-Regular',
                          // Remove default underline
                          decoration: TextDecoration.none,
                        ),
                        gradient: LinearGradient(
                          colors: [
                            Color(0XFFF0BD00),
                            Color(0XFFFC6240),
                          ],
                        ),
                      ),

                      // Gradient underline positioned under the text
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 1, // thickness of underline
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0XFFF0BD00),
                                Color(0XFFFC6240),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                // it's very easy container
                Container(
                  height: 261,
                  width: 335,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0XFF161616),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          const Text(
                            'Ready to Lounch?',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),

                        ],
                      ),
                      const SizedBox(height: 26),
                      Text(
                        'Connect your wallet to start creating\nyour Artist Coin.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Color(0XFFCECECE),
                          fontFamily: 'Outfit-Regular'
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'It only takes a few steps to set things\nUp and share it with your fans.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Color(0XFFCECECE),
                            fontFamily: 'Outfit-Regular'
                        ),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        height: 38,
                        width: 135,
                        decoration: BoxDecoration(
                          border: GradientBoxBorder(
                            width: 1,
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [

                                    Color(0XFFF0BD00),
                                    Color(0XFFFC6240),
                                    Color(0XFFFC6240),


                          ])),
                          borderRadius: BorderRadius.circular(100),
                          gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                            Color(0XFF460E02),
                            Color(0XFF161616),

                          ]),

                        ),

                        child: Center(
                          child: GradientText(
                              text: 'Get Started',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w200,
                                fontFamily: 'Outfit-Regular'
                              ),
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Color(0XFFF0BD00),
                                    Color(0XFFFC6240),

                              ])),
                        ),
                      ),
                      const SizedBox(height: 4),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 14),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Why create a coin?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        color: Color(0XFFFFFFFF),
                        fontFamily: 'Outfit-Regular'
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Create new ways to earn, reward your fans, and '
                          'Grow your community - all powered by your Artist Coin.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: Color(0XFFFFFFFF),
                          fontFamily: 'Outfit-Regular',
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(AppIcons.tempBorderIcon, scale: 4,),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16,),
                      child: Column(
                        children: [
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            child: Align(
                                alignment:  Alignment.centerLeft,
                                child: Image.asset(AppIcons.getPaidIcon, scale: 4,)),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, ),
                            child: Row(
                              children: [
                                const Text(
                                  'Get Paid',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),

                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, ),
                            child: Row(
                              children: [
                                const Text(
                                  'Earn fees whenever fans buy\nOr sell your Coin.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                    color: Color(0XFFCECECE),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Stack(
                  alignment: Alignment.center,
                  children: [

                    Image.asset(AppIcons.tempBorderIcon, scale: 4,),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16,),
                      child: Column(
                        children: [
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            child: Align(
                                alignment:  Alignment.centerLeft,
                                child: Image.asset(AppIcons.rewardIcon, scale: 4,)),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, ),
                            child: Row(
                              children: [
                                const Text(
                                  'Reward Fans',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),

                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, ),
                            child: Row(
                              children: [
                                const Text(
                                  'Give holders exclusive content,\nmusic, or perks.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                    color: Color(0XFFCECECE),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [

                    Image.asset(AppIcons.tempBorderIcon, scale: 4,),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16,),
                      child: Column(
                        children: [
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            child: Align(
                                alignment:  Alignment.centerLeft,
                                child: Image.asset(AppIcons.communityIcon, scale: 4,)),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, ),
                            child: Row(
                              children: [
                                const Text(
                                  'Grow Community',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),

                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16, ),
                            child: Row(
                              children: [
                                const Text(
                                  'Strengthen bonds with your biggest\nSupporters.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                    color: Color(0XFFCECECE),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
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
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _colorChips(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0XFF161616),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0XFFFC6240)),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0XFFF0BD00),
          fontSize: 14,
          fontWeight: FontWeight.w500,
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
        child: Text(
          text,
          style: const TextStyle(color: Colors.white),
        ),
      );
    } else {
      return Text(
        text,
        style: const TextStyle(color: Colors.grey),
      );
    }
  }

}