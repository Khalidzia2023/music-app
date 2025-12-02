import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/password_screens/logout_box.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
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
            height: 465,
            width: 335,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.backgroundColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: 12,),
                  Text('Change password', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),),
                  SizedBox(height: 12,),
                  Text('Old password', style: TextStyle(color: Color(0XFFCECECE), fontSize: 14, fontWeight: FontWeight.w300),),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Gulap1986G',
                      hintStyle: TextStyle(
                        color: Color(0XFFCECECE),
                        fontSize: 14,
                        fontWeight: FontWeight.w300
                      ),
                      suffixIcon: Icon(Icons.remove_red_eye, color: Color(0XFFFC6240)),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Color(0XFFFC6240)),
                      ),

                    ),
                  ),
                  SizedBox(height: 20),
                  Text('New password', style: TextStyle(color: Color(0XFFCECECE), fontSize: 14, fontWeight: FontWeight.w300),),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Gulap1986G',
                      hintStyle: TextStyle(
                          color: Color(0XFFCECECE),
                          fontSize: 14,
                          fontWeight: FontWeight.w300
                      ),
                      suffixIcon: Icon(Icons.remove_red_eye, color: Color(0XFFFC6240)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Color(0XFFFC6240)),
                      ),

                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Repeat password', style: TextStyle(color: Color(0XFFCECECE), fontSize: 14, fontWeight: FontWeight.w300),),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Gulap1986G',
                      hintStyle: TextStyle(
                          color: Color(0XFFCECECE),
                          fontSize: 14,
                          fontWeight: FontWeight.w300
                      ),
                      suffixIcon: Icon(Icons.remove_red_eye, color: Color(0XFFFC6240)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Color(0XFFFC6240)),
                      ),

                    ),
                  ),



                  SizedBox(height: 24),
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => LogoutScreenView()));
                    },
                    child: Container(
                      height: 43,
                      width: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        gradient: LinearGradient(colors: [
                          AppColors.gradientColorD00,
                          AppColors.gradientColor40
                        ]),
                      ),
                      child: Center(child: Text('Save new Password', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.primaryColor0A),)),
                    ),
                  ),
                  SizedBox(height: 12,),
                  Align(
                      alignment: Alignment.center,
                      child: Text('Cancel', style: TextStyle(color: Color(0XFFFC6240), fontSize: 16, fontWeight: FontWeight.w300),)),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
