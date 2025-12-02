import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

class FavouriteArtistsView extends StatefulWidget {
  const FavouriteArtistsView({super.key});

  @override
  State<FavouriteArtistsView> createState() => _FavouriteArtistsViewState();
}

class _FavouriteArtistsViewState extends State<FavouriteArtistsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor0A,
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.chevron_left)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  Text(
                    "Favourite  ",
                    style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
                  ),
                  Text(
                    "Artists",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ],
              ),
            ),

            ListView.builder(
              itemCount: 4,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  padding: EdgeInsets.all(8), // optional padding inside container
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: AppColors.backgroundColor,
                  ),
                  child: Row(
                    children: [
                      // Medal icon
                      Image.asset(
                        AppIcons.medalIcon,
                        scale: 4,
                      ),
                      SizedBox(width: 8),

                      // Circle image
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage(AppImages.hatGirl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),

                      // Title + subtitle
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Imagine Dragons',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '234 followers',
                              style: TextStyle(
                                color: Color(0xFFACACAC),
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                );
              },
            ),


            Stack(
              children: [
              Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              padding: EdgeInsets.all(8), // optional padding inside container
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: AppColors.backgroundColor,
              ),
              child: Row(
                children: [
                  // Medal icon
                  Image.asset(
                    AppIcons.medalIcon,
                    scale: 4,
                  ),
                  SizedBox(width: 8),

                  // Circle image
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(AppImages.hatGirl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),

                  // Title + subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Imagine Dragons',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '234 followers',
                          style: TextStyle(
                            color: Color(0xFFACACAC),
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  Icon(CupertinoIcons.right_chevron, color: Color(0XFFACACAC), size: 20,)

                ],
              ),
            ),
                Positioned(
                  top: 6,
                  left: 12,
                  child: Container(
                    width: 16,
                    height: 73,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border(
                        left: BorderSide(color: Color(0XFF90402E), width: 4),
                      ),
                    ),
                    
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
