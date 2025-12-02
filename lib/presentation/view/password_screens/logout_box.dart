import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

class LogoutScreenView extends StatefulWidget {
  const LogoutScreenView({super.key});

  @override
  State<LogoutScreenView> createState() => _LogoutScreenViewState();
}

class _LogoutScreenViewState extends State<LogoutScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(AppImages.blurImage), fit: BoxFit.cover)
        ),
        child: Center(
          child: Container(
            height: 215,
            width: 335,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.backgroundColor,
            ),
            child: Column(
              children: [
                SizedBox(height: 12,),
                Text('Log out', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),),
                SizedBox(height: 12,),
                Text(
                  textAlign: TextAlign.center,
                  'Are you sure you want to log out of your\naccount?', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w400),),
                SizedBox(height: 24),
                Container(
                  height: 43,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    gradient: LinearGradient(colors: [
                      AppColors.gradientColorD00,
                      AppColors.gradientColor40
                    ]),
                  ),
                  child: Center(child: Text('Logout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.primaryColor0A),)),
                ),
                SizedBox(height: 12,),
                Text('Cancel', style: TextStyle(color: Color(0XFFFC6240), fontSize: 16, fontWeight: FontWeight.w300),),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
