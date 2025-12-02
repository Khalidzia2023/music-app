import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/explore_screens/explore_screen.dart';
import 'package:air_app/presentation/view/favourite_artists/favourite_artists.dart';
import 'package:air_app/presentation/view/new_release/new_release.dart';
import 'package:air_app/presentation/view/wallet_screen/wallet_screen.dart';
import 'package:flutter/material.dart';

class ExploreMenuView extends StatefulWidget {
  const ExploreMenuView({super.key});

  @override
  State<ExploreMenuView> createState() => _ExploreMenuViewState();
}

class _ExploreMenuViewState extends State<ExploreMenuView>
{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
              image: AssetImage(AppImages.exploreMenuImage
              ), fit: BoxFit.cover)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),topRight: Radius.circular(24),
                ),
                color: Color(0XFF161616),
                border: Border(top: BorderSide(color: AppColors.gradientColor40))
              ),
          child: Column(
            children: [
              SizedBox(height: 40),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => WalletScreenView()));
                },
                child: Container(
                            height: 43,
                            width: 263,
                            decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: LinearGradient(colors: [
                    AppColors.backgroundColor,
                    Color(0XFF460E02)
                  ]),
                  border: Border.all(color: Color(0XFFFC6240))
                            ),
                child: Center(child: Text('Connect wallet', style: TextStyle(color: Color(0XFFFC6240)),)),
                            ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ExploreTabBarView()));
                },
                child: Container(
                  height: 43,
                  width: 263,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: Color(0XFFFC6240))
                  ),
                  child: Center(child: Text('Publish track', style: TextStyle(color: Color(0XFFFC6240)),)),
                ),
              ),
              SizedBox(height: 10),
              ListTile(
                leading: Icon(Icons.keyboard_arrow_down, color: Color(0XFF5F5F5F)),
                title: Text('MY PLAYLISTS', style: TextStyle(color: Color(0XFFACACAC), ),),
                trailing: Icon(Icons.add, color: Colors.deepOrange,),
              ),
              ListTile(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NewReleaseView()));
                },
                leading: Image.asset(AppIcons.musicIcon, color: Color(0XFFFC6240), scale: 3.7),
                title: Text('NEW RELEASES', style: TextStyle(color: Color(0XFFACACAC), ),),
              ),
              ListTile(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => FavouriteArtistsView()));
                },
                leading: Icon(Icons.favorite_border_outlined, color: Color(0XFFFC6240)),
                title: Text('FAVOURITE ARTISTS', style: TextStyle(color: Color(0XFFACACAC), ),),
              ),
              Container(
                height: 6,
                color: Colors.black,
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 12,
                children: [
                  // Container(
                  //   height: 42,
                  //   width: 42,
                  //   decoration: BoxDecoration(
                  //     color: Color(0XFF242424),
                  //     shape: BoxShape.circle
                  //   ),
                  //   child: Icon(Icons.facebook, color: Colors.white,),
                  //
                  // ),
                  // Container(
                  //   height: 42,
                  //   width: 42,
                  //   decoration: BoxDecoration(
                  //       color: Color(0XFF242424),
                  //       shape: BoxShape.circle
                  //   ),
                  //   child: Icon(Icons.insert_chart, color: Colors.white,),
                  //
                  // ),
                  // Container(
                  //   height: 42,
                  //   width: 42,
                  //   decoration: BoxDecoration(
                  //       color: Color(0XFF242424),
                  //       shape: BoxShape.circle
                  //   ),
                  //   child: Icon(Icons.twelve_mp, color: Colors.white,),
                  //
                  // ),

                  Image.asset(AppIcons.darkFbIcon, scale: 4,),
                  Image.asset(AppIcons.darkInstaIcon, scale: 4,),
                  Image.asset(AppIcons.darkTwitterIcon, scale: 4,),

                ],
              ),

            ],
          )
            ),
          ],
        ),
      ),
    );
  }
}
