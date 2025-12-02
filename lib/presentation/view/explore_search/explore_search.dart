import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';


class ExploreSearchView extends StatefulWidget {
  const ExploreSearchView({super.key});

  @override
  State<ExploreSearchView> createState() => _ExploreSearchViewState();
}

class _ExploreSearchViewState extends State<ExploreSearchView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor0A,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.chevron_left)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              height: 48,
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(width: 20),
                  Image.asset(AppIcons.searchIcon, scale: 4),
                  const SizedBox(width: 10),
                  Text(
                    'What do you want to listen to?',
                    style: TextStyle(color: AppColors.primaryColor0A, fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
