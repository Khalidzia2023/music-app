import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

class NewReleaseView extends StatefulWidget {
  const NewReleaseView({super.key});

  @override
  State<NewReleaseView> createState() => _NewReleaseViewState();
}

class _NewReleaseViewState extends State<NewReleaseView> {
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
                    "New ",
                    style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
                  ),
                  Text(
                    "Releases",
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
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: AppColors.backgroundColor,
                  ),
                  child: ListTile(
                    leading: Image.asset(AppImages.blackGuy, scale: 4),
                    title: Text(
                      'Welcome to Horrorwood',
                      style: TextStyle(
                        color: Color(0XFFFFFFFF),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    subtitle: Text(
                      'Ice Nine Kills',
                      style: TextStyle(
                        color: Color(0XFFACACAC),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                );
              },
            ),

            Stack(
              children: [
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: AppColors.backgroundColor,
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Image.asset(AppImages.blackGuy, scale: 4),
                    title: Text(
                      'Welcome to Horrorwood',
                      style: TextStyle(
                        color: Color(0XFFFFFFFF),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    subtitle: Text(
                      'Ice Nine Kills',
                      style: TextStyle(
                        color: Color(0XFFACACAC),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min, // Important! keeps row compact
                      children: [
                        Icon(
                          Icons.favorite_outline,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 4), // spacing between icons
                        Icon(
                          Icons.more_vert_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ),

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
