import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';
import '../../constant/app_colors.dart';
import '../artist_coins/artist_coins.dart';
import '../widgets/border_gradient.dart';
import '../widgets/gradient_text.dart';


// class MyLibraryScreenView extends StatefulWidget {
//   const MyLibraryScreenView({super.key});
//
//   @override
//   State<MyLibraryScreenView> createState() => _MyLibraryScreenViewState();
// }
//
// class _MyLibraryScreenViewState extends State<MyLibraryScreenView>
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Row(
//               children: [
//                 Text(
//                   "My ",
//                   style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
//                 ),
//                 Text(
//                   " Library",
//                   style: TextStyle(fontSize: 22, color: Colors.white),
//                 ),
//                 Spacer(),
//                 Container(
//                   height: 32,
//                   width: 70,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(100),
//                     color: Color(0XFF161616),
//                     border: Border.all(color: Color(0XFF242424)),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Text(
//                         'All',
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w300,
//                           fontFamily: 'Outfit-Regular',
//                           color: Color(0XFFACACAC),
//                         ),
//                       ),
//                       Icon(
//                         Icons.keyboard_arrow_down_outlined,
//                         color: Color(0XFFACACAC),
//                         size: 18,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Tabs with gradient only on selected
//           TabBar(
//             controller: _tabController,
//             labelPadding: const EdgeInsets.symmetric(vertical: 12),
//             indicatorColor: Colors.transparent,
//             dividerColor: Colors.transparent,
//             labelStyle: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//             unselectedLabelStyle: const TextStyle(fontSize: 16),
//             unselectedLabelColor: Colors.grey,
//             tabs: [
//               _buildTab("Tracks", 0),
//               _buildTab("Albums", 1),
//               _buildTab("Favourites", 2),
//               _buildTab("PlayLists", 3),
//               _buildTab("Purchase", 4),
//             ],
//           ),
//
//           // TabBarView
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//
//                 Image.asset('12.'),
//                 Image.asset('12.'),
//                 Image.asset('12.'),
//                 Image.asset('12.'),
//                 Image.asset('12.'),
//
//
//               ],
//             ),
//           ),
//         ],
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


/// new

class MyLibraryScreenView extends StatefulWidget {
  const MyLibraryScreenView({super.key});

  @override
  State<MyLibraryScreenView> createState() => _MyLibraryScreenViewState();
}

class _MyLibraryScreenViewState extends State<MyLibraryScreenView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // update gradient on selected tab
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                const Text(
                  "My ",
                  style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
                ),
                const Text(
                  "Library",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
                const Spacer(),
                Container(
                  height: 32,
                  width: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: const Color(0XFF161616),
                    border: Border.all(color: const Color(0XFF242424)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Text(
                        'All',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                          fontFamily: 'Outfit-Regular',
                          color: Color(0XFFACACAC),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_outlined,
                        color: Color(0XFFACACAC),
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // TabBar
          TabBar(
            controller: _tabController,
            labelPadding: const EdgeInsets.symmetric(vertical: 12),
            indicatorColor: Colors.transparent,
            dividerColor: Colors.transparent,
            labelStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            unselectedLabelStyle: const TextStyle(fontSize: 16),
            unselectedLabelColor: Colors.grey,
            tabs: List.generate(5, (index) {
              final labels = ["Tracks", "Albums", "Favourites", "PlayLists", "Purchase"];
              return _buildTab(labels[index], index);
            }),
          ),

          // TabBarView
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // All contents here
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 325,
                          height: 540,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Color(0XFF161616),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            child: Column(
                              children: [
                                // welcome to horrorword
                                Row(
                                  spacing: 12,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Image.asset(
                                          AppIcons.medalIcon,
                                          scale: 4,
                                        ),
                                        SizedBox(height: 8),
                                        Image.asset(
                                          AppIcons.medalIcon,
                                          scale: 4,
                                        ),
                                      ],
                                    ),

                                    Container(
                                      height: 72,
                                      width: 72,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AppImages.girlImage,
                                          ),
                                        ),
                                      ),
                                    ),

                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "Welcome to Horrorwood",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          spacing: 8,
                                          children: [
                                            Text(
                                              overflow: TextOverflow.ellipsis,
                                              "Liam carter",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0XFFCECECE),
                                              ),
                                            ),
                                            Image.asset(
                                              AppIcons.checkIcon,
                                              scale: 4,
                                            ),
                                            Image.asset(
                                              AppIcons.liamIcon,
                                              scale: 4,
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 14),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          spacing: 8,
                                          children: [
                                            Icon(
                                              CupertinoIcons.play,
                                              color: Color(0XFFACACAC),
                                              size: 14,
                                            ),
                                            Text(
                                              overflow: TextOverflow.ellipsis,
                                              "03:43:02",
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Color(0XFFCECECE),
                                              ),
                                            ),
                                            Text(
                                              overflow: TextOverflow.ellipsis,
                                              "|",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0XFFCECECE),
                                              ),
                                            ),
                                            Icon(
                                              Icons.favorite_border_outlined,
                                              color: Color(0XFFACACAC),
                                              size: 14,
                                            ),
                                            Text(
                                              overflow: TextOverflow.ellipsis,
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

                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Text(
                                    '1',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  title: Text(
                                    'Girls that dance',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  subtitle: Text('by Liam carter '),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('3:26'),
                                      SizedBox(width: 20),
                                    ],
                                  ),
                                ),

                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Text(
                                    '2',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  title: Text(
                                    'Girls that dance',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  subtitle: Text('by Liam carter '),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('3:26'),
                                      SizedBox(width: 20),
                                    ],
                                  ),
                                ),

                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Text(
                                    '3',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  title: Text(
                                    'Girls that dance',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  subtitle: Text('by Liam carter '),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('3:26'),
                                      SizedBox(width: 20),
                                    ],
                                  ),
                                ),

                                Stack(
                                  children: [
                                    ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading: Image.asset(
                                        AppIcons.onlyPlayIcon,
                                        scale: 3.6,
                                      ),
                                      title: Text(
                                        'Girls that dance',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      subtitle: Text('by Liam carter '),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text('3:26'),
                                          Icon(
                                            Icons.more_vert_rounded,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Text(
                                    '4',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  title: Text(
                                    'Girls that dance',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  subtitle: Text('by Liam carter '),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('3:26'),
                                      SizedBox(width: 20),
                                    ],
                                  ),
                                ),

                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Text(
                                    '5',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  title: Text(
                                    'Girls that dance',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  subtitle: Text('by Liam carter '),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('3:26'),
                                      SizedBox(width: 20),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Profiles content here
                SingleChildScrollView(
                  child: Column(
                    children: [
                      // filters & most relevant
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 10,
                          children: [
                            Container(
                              height: 34,
                              width: 116,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: GradientBoxBorder(
                                  width: 1,
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0XFFF0BD00),
                                      Color(0XFFFC6240),
                                    ],
                                  ),
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  GradientText(
                                    text: 'Filters',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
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
                                  Container(
                                    height: 16,
                                    width: 24,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.gradientColor40,
                                          AppColors.gradientColorD00,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '10',
                                        style: TextStyle(
                                          color: Color(0XFF0A0A0A),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.filter_list_rounded,
                                    color: Color(0XFFFC6240),
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 34,
                              width: 124,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: GradientBoxBorder(
                                  width: 1,
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0XFFF0BD00),
                                      Color(0XFFFC6240),
                                    ],
                                  ),
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Most relevant',
                                    style: TextStyle(
                                      color: AppColors.gradientColor40,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),

                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Color(0XFFFC6240),
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      GridView.builder(
                        itemCount: 6,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          mainAxisSpacing: 12,
                        ),
                        itemBuilder: (context, index) {
                          bool isSelected = index == 1; // index 1 is special
                          Color playButtonColor = isSelected
                              ? Colors.orange
                              : Colors.grey;
                          Color heartIconColor = isSelected
                              ? Colors.red
                              : Color(0XFFACACAC);

                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: isSelected
                                  ? GradientBoxBorder(
                                width: 1,
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Color(0XFFF0BD00),
                                    Color(0XFFFC6240),
                                  ],
                                ),
                              )
                                  : null, // border for index 1
                            ),
                            padding: EdgeInsets.all(8),
                            child: Column(
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      height: 152,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AppImages.girlImage,
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    // Play button overlay
                                    if (isSelected)
                                      Positioned(
                                        right: 4,
                                        bottom: 4,
                                        child: GestureDetector(
                                          onTap: () {
                                            print(
                                              "Play button tapped at index $index",
                                            );
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: playButtonColor,
                                            ),
                                            padding: EdgeInsets.all(6),
                                            child: Icon(
                                              Icons.play_arrow,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                // Text and icons inside the border
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Welcome to Horrorwood",
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Liam Carter",
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0XFFCECECE),
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(
                                          CupertinoIcons.play,
                                          color: Color(0XFFACACAC),
                                          size: 14,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          "03:43:02",
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          "|",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        Icon(
                                          Icons.favorite,
                                          color: heartIconColor,
                                          size: 14,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          "1569",
                                          overflow: TextOverflow.ellipsis,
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
                    ],
                  ),
                ),
                // Tracks content here
                SingleChildScrollView(
                  child: Column(
                    children: [
                      // filters & most relevant
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 10,
                          children: [
                            Container(
                              height: 34,
                              width: 116,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: GradientBoxBorder(
                                  width: 1,
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0XFFF0BD00),
                                      Color(0XFFFC6240),
                                    ],
                                  ),
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  GradientText(
                                    text: 'Filters',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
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
                                  Container(
                                    height: 16,
                                    width: 24,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.gradientColor40,
                                          AppColors.gradientColorD00,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '10',
                                        style: TextStyle(
                                          color: Color(0XFF0A0A0A),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.filter_list_rounded,
                                    color: Color(0XFFFC6240),
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 34,
                              width: 124,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: GradientBoxBorder(
                                  width: 1,
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0XFFF0BD00),
                                      Color(0XFFFC6240),
                                    ],
                                  ),
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Most relevant',
                                    style: TextStyle(
                                      color: AppColors.gradientColor40,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),

                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Color(0XFFFC6240),
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
                // Albums content here
                SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      // filters & most relevant
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 10,
                          children: [
                            Container(
                              height: 42,
                              width: 112,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: Color(0XFFFC6240),
                                  width: 1,
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Filters',
                                    style: TextStyle(
                                      color: AppColors.gradientColor40,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                  Container(
                                    height: 16,
                                    width: 24,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.gradientColor40,
                                          AppColors.gradientColorD00,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '10',
                                        style: TextStyle(
                                          color: Color(0XFF0A0A0A),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.filter_list_rounded,
                                    color: Color(0XFFFC6240),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 42,
                              width: 112,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: Color(0XFFFC6240),
                                  width: 1,
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Most relevant',
                                    style: TextStyle(
                                      color: AppColors.gradientColor40,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),

                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Color(0XFFFC6240),
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        spacing: 14,
                        children: [
                          GestureDetector(
                            onTap:(){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ArtistsCoinsView()));
                            },
                            child: Container(
                              height: 233,
                              width: 162,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color(0XFFA9432C),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0XFFA9432C),
                                    Color(0XFF0A0A0A),
                                    Color(0XFF0A0A0A),
                                    Color(0XFF0A0A0A),
                                  ],
                                ),
                                border: GradientBoxBorder(
                                  width: 1,
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomLeft,
                                    end: Alignment.topRight,
                                    colors: [
                                      Color(0XFFF0BD00),
                                      Color(0XFFFC6240),
                                    ],
                                  ),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(AppIcons.addIcon, scale: 4),
                                  SizedBox(height: 16),
                                  GradientText(
                                    text: 'create new playlist',
                                    style: TextStyle(
                                      fontFamily: 'Outfit-Regular',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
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
                                ],
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              Container(
                                height: 152,
                                width: 152,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  image: DecorationImage(
                                    image: AssetImage(AppImages.girlImage),
                                  ),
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
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "Liam carter",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Icon(
                                          CupertinoIcons.play,
                                          color: Color(0XFFACACAC),
                                          size: 14,
                                        ),
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "03:43:02",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "|",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                        Icon(
                                          Icons.favorite_border_outlined,
                                          color: Color(0XFFACACAC),
                                          size: 14,
                                        ),
                                        Text(
                                          overflow: TextOverflow.ellipsis,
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
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        spacing: 14,
                        children: [

                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              gradient: LinearGradient(
                                colors: [
                                  Colors.orange,
                                  Colors.red,
                                ], // gradient for border
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            padding: EdgeInsets.all(2), // border thickness
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  6,
                                ), // inner radius slightly smaller
                                color: Color(
                                  0xFF242323,
                                ), // background color inside border
                              ),
                              padding: EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        height: 152,
                                        width: 152,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                          image: DecorationImage(
                                            image: AssetImage(
                                              AppImages.girlImage,
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      // Optional play button at index 1 (example)
                                      Positioned(
                                        right: 8,
                                        bottom: 8,
                                        child: GestureDetector(
                                            onTap: () {
                                              print("Play tapped");
                                            },
                                            child: Image.asset(AppIcons.playBtnIcon, scale: 4,)
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Welcome to Horrorwood",
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "Liam Carter",
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0XFFCECECE),
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Image.asset(AppIcons.playColorIcon, scale: 4,),
                                          SizedBox(width: 4),
                                          Text(
                                            "03:43:02",
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: Color(0XFFCECECE),
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            "|",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0XFFCECECE),
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Image.asset(AppIcons.heartColorIcon, scale: 4.6,),
                                          SizedBox(width: 4),
                                          Text(
                                            "1569",
                                            overflow: TextOverflow.ellipsis,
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
                            ),
                          ),

                          Column(
                            children: [
                              Container(
                                height: 152,
                                width: 152,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  image: DecorationImage(
                                    image: AssetImage(AppImages.girlImage),
                                  ),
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
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "Liam carter",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Icon(
                                          CupertinoIcons.play,
                                          color: Color(0XFFACACAC),
                                          size: 14,
                                        ),
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "03:43:02",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          "|",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0XFFCECECE),
                                          ),
                                        ),
                                        Icon(
                                          Icons.favorite_border_outlined,
                                          color: Color(0XFFACACAC),
                                          size: 14,
                                        ),
                                        Text(
                                          overflow: TextOverflow.ellipsis,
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
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Playlists content here
                SingleChildScrollView(
                  child: Column(
                    children: [

                      // filters & most relevant
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 10,
                          children: [
                            Container(
                              height: 42,
                              width: 112,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: Color(0XFFFC6240),
                                  width: 1,
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Filters',
                                    style: TextStyle(
                                      color: AppColors.gradientColor40,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                  Container(
                                    height: 16,
                                    width: 24,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.gradientColor40,
                                          AppColors.gradientColorD00,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '10',
                                        style: TextStyle(
                                          color: Color(0XFF0A0A0A),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.filter_list_rounded,
                                    color: Color(0XFFFC6240),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 42,
                              width: 112,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: Color(0XFFFC6240),
                                  width: 1,
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.backgroundColor,
                                    AppColors.orangeColor02,
                                  ],
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Most relevant',
                                    style: TextStyle(
                                      color: AppColors.gradientColor40,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),

                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Color(0XFFFC6240),
                                    size: 16,
                                  ),
                                ],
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
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String text, int index) {
    final bool isSelected = _tabController.index == index;

    if (isSelected) {
      return ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0XFFFC6240), Color(0XFFF0BD00)],
        ).createShader(bounds),
        child: Text(text, style: const TextStyle(color: Colors.white)),
      );
    } else {
      return Text(text, style: const TextStyle(color: Colors.grey));
    }
  }
}




