import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/artist_coins/started_artist_coin.dart';
import 'package:air_app/presentation/view/explore_screens/explore_screen.dart';
import 'package:air_app/presentation/view/signup_listener/signup_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/border_gradient.dart';
import '../widgets/gradient_text.dart';

class ArtistsCoinsView extends StatefulWidget {
  const ArtistsCoinsView({super.key});

  @override
  State<ArtistsCoinsView> createState() => _ArtistsCoinsViewState();
}

class _ArtistsCoinsViewState extends State<ArtistsCoinsView>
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

  final List<String> listImages = [
    AppImages.yellowGirl,
    AppImages.boyImage,
    AppImages.tatooGirl,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      drawer: const CustomDrawer(),

      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Image.asset(AppIcons.appLogoIcon, scale: 4.4),
          const SizedBox(width: 80),
          Image.asset(AppIcons.searchIcon, scale: 4),
          const SizedBox(width: 18),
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
                        'Discover Artist Coins',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'You can find coins of artists for yourself and buy them',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
          
                      // Search bar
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
                              'Search',
                              style: TextStyle(color: Color(0XFF0A0A0A), fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                          ],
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
                          AppColors.orangeColor02,
                          AppColors.backgroundColor,

                    ]),
                      border: Border(
                        bottom: BorderSide(color: Color(0XFFFC6240), width: 2),
                        left: BorderSide(color: Color(0XFFFC6240), width: 1),
                        right: BorderSide(color: Color(0XFFFC6240), width: 1),
                        // top:  BorderSide(color: Color(0XFF000000), width: 1),
                      )
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 12),
                      Container(
                        height: 38,
                        width: 108,
                        decoration: BoxDecoration(
                          border: GradientBoxBorder(
                              width: 1,
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Color(0XFFF0BD00),
                                    Color(0XFFFC6240),

                          ])),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 12),
                            Image.asset(AppIcons.checkIcon, height: 16, width: 16,),
                            SizedBox(width: 10),
                            Text('Required', style: TextStyle(
                                color: Color(0XFFACACAC)
                            ),),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        textAlign: TextAlign.center,
                        'Launch your own\nArtist Coin!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 18),
          
                      // Search bar
                      GestureDetector(
                        onTap: (){
                          Navigator.push(
                              context, MaterialPageRoute(builder: (context)
                               => StartedArtistsCoinsView()));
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

                                  Color(0XFFFC6240),
                                  Color(0XFFFC6240),

                            ]),

                          ),
                          child:  Center(
                            child: Text(
                              'Get Started',
                              style: TextStyle(
                                  color: Color(0XFF0A0A0A), fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                fontFamily: 'Outfit-Regular'
                              ),
                            ),
                          ),
                        ),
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
                      color: AppColors.backgroundColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          const Text(
                            'It\'s very easy and\nsimple.!',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                          Container(
                            height: 38,
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.deepOrange),
                              borderRadius: BorderRadius.circular(100),

                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 12),
                                Image.asset(AppIcons.helpIcon, scale: 3.6,),
                                SizedBox(width: 10),
                                GradientText(text: 'Help',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'Outfit-Regular'
                                    ),
                                    gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [

                                      Color(0XFFF0BD00),
                                      Color(0XFFFC6240),

                                    ]))

                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          SizedBox(width: 8),
                          const Text(
                            'Launch your Coin',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          SizedBox(width: 8),
                          const Text(
                            'Start collecting trading fees',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Image.asset(AppIcons.justCheckIcon, height: 20, width: 20,),
                          SizedBox(width: 8),
                          const Text(
                            'Offer exclusive perks to your fans',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text('Artists Coin ', style: TextStyle(
                        color: Color(0XFFACACAC),
                        fontWeight: FontWeight.w300,
                        fontFamily: 'Outfit-Regular',
                        fontSize: 22
                      ),),
                      Text(' Exсlusives', style: TextStyle(
                        color: Color(0XFFFFFFFF),
                        fontWeight: FontWeight.w300,
                          fontFamily: 'Outfit-Regular',
                        fontSize: 22
                      ),),
                      Spacer(),
                      Container(
                        height: 32,
                        width: 85,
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
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0XFF161616),
                              Color(0XFF460E02),


                            ]),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text('Filters', style: TextStyle(
                                color: Color(0XFFFC6240),
                              fontFamily: 'Outfit-Regular',
                              fontSize: 12
                            ),),
                            Icon(Icons.filter_list_rounded, color: Color(0XFFFC6240), size: 16,),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
                                listImages[index],
                                scale: 4,),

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
                                          border: GradientBoxBorder(
                                              width: 1,
                                              gradient: LinearGradient(
                                                begin: Alignment.centerLeft,
                                                 end: Alignment.centerRight,
                                              colors: [

                                                Color(0XFFF0BD00),
                                                Color(0XFFFC6240),


                                              ])),
                                          gradient: LinearGradient(
                                              colors: [
                                                Color(0XFF161616),
                                                Color(0XFF460E02),

                                              ])
                                      ),
                                      child: Center(
                                        child: GradientText(
                                            text: 'Buy Coin',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w300,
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