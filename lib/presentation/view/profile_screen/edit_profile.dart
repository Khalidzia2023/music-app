import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/widgets/gradient_text.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

class EditProfileScreenView extends StatefulWidget {
  const EditProfileScreenView({super.key});

  @override
  State<EditProfileScreenView> createState() => _EditProfileScreenViewState();
}

class _EditProfileScreenViewState extends State<EditProfileScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFA8A2A2).withValues(alpha: .15),
      body: SingleChildScrollView(

        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              SizedBox(height: 40),
              Image.asset(AppIcons.appLogoIcon, scale: 4.4),
              SizedBox(height: 20),
              Container(
                width: 340,
                height: 1600,
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.black
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24,),
                    Text('Edit personal information', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),),
                    SizedBox(height: 20),
                    Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 160,
                            width: 160,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(image: AssetImage(AppImages.profileGirlImage), fit: BoxFit.fill)
                            ),
                          ),
                          Positioned(
                              bottom: -20,
                              left: 50,
                              child: Image.asset(AppIcons.circularImgIcon, scale: 4,))
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Text('Full Name',
                      style: TextStyle(color: Color(0XFFCECECE), fontSize: 14, fontWeight: FontWeight.w400,
                        fontFamily: 'Outfit-Regular'
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage(AppImages.tempContBorderImg), fit: BoxFit.fill),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextFormField(
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                            color: Color(0xFFCECECE),
                            fontFamily: 'Outfit-Regular'
                        ),
                        decoration: InputDecoration(
                          hintText: 'Jane Cooper',
                          hintStyle: TextStyle(
                            color: Color(0XFFCECECE),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Outfit-Regular',
                          ),
                          border: InputBorder.none, // important to remove default border
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),
                    Text('Email', style: TextStyle(color: Color(0XFFCECECE), fontSize: 14, fontWeight: FontWeight.w400,
                        fontFamily: 'Outfit-Regular'
                    )),
                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage(AppImages.tempContBorderImg), fit: BoxFit.fill),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextFormField(
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Color(0xFFCECECE),
                          fontFamily: 'Outfit-Regular'
                        ),
                        decoration: InputDecoration(
                          hintText: 'dolores.chambers@example.com',
                          hintStyle: TextStyle(
                            color: Color(0XFFCECECE),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Outfit-Regular',
                          ),
                          border: InputBorder.none, // important to remove default border
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text('Description', style: TextStyle(color: Color(0XFFCECECE), fontSize: 14, fontWeight: FontWeight.w400,
                        fontFamily: 'Outfit-Regular'
                    ),),
                    SizedBox(height: 10),
                    Container(
                      height: 160,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage(AppImages.tempDescBorderImg), fit: BoxFit.fill),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          // max lines 10
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFFCECECE),
                              fontFamily: 'Outfit-Regular'
                          ),
                          decoration: InputDecoration(
                            hintText: 'Lorem Ipsum is simply dummy text of\n'
                                'the printing and typesetting industry.\n Lorem Ipsum has been the industry\'s\nstandard dummy text ever since.',
                            hintStyle: TextStyle(
                              color: Color(0XFFCECECE),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Outfit-Regular',
                            ),
                            border: InputBorder.none, // important to remove default border
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                Row(
                  children: [
                    Text('Social media ', style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Outfit-Bold'
                    ),
                    ),
                    // GradientText(
                    //     text: '(optional)',
                    //     style: TextStyle(
                    //         fontSize: 14,
                    //         fontWeight: FontWeight.w400,
                    //         fontFamily: 'Outfit-Regular'
                    //     ),
                    //     gradient: LinearGradient(
                    //         begin: Alignment.topRight,
                    //         end: Alignment.bottomCenter,
                    //         colors: [
                    //           Color(0XFF242424),
                    //           Color(0XFFFC6240),
                    //         ])),
                    Image.asset(AppIcons.tempOptionalIcon, scale: 4,)
                  ],
                ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'http://www.facebook',
                        prefixIcon: Image.asset(AppIcons.fbFillColorIcon, scale: 4,),
                        labelStyle: TextStyle(
                          color: Color(0XFFCECECE),
                          fontSize: 14,
                          fontWeight: FontWeight.w200,
                          fontFamily: 'Outfit-Regular',
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'http://www.instagram',
                        labelStyle: TextStyle(
                          color: Color(0XFFCECECE),
                          fontSize: 14,
                          fontWeight: FontWeight.w200,
                          fontFamily: 'Outfit-Regular',
                        ),
                        prefixIcon: Image.asset(AppIcons.instaFillColorIcon, scale: 4,),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'http://www.whatsapp',
                        labelStyle: TextStyle(
                          color: Color(0XFFCECECE),
                          fontSize: 14,
                          fontWeight: FontWeight.w200,
                          fontFamily: 'Outfit-Regular',
                        ),
                        prefixIcon: Image.asset(AppIcons.whatsappFillColorIcon, scale: 4,),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'http://www.youtube',
                        prefixIcon: Image.asset(AppIcons.ytbFillColorIcon, scale: 4,),
                        labelStyle: TextStyle(
                          color: Color(0XFFCECECE),
                          fontSize: 14,
                          fontWeight: FontWeight.w200,
                          fontFamily: 'Outfit-Regular',
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Color(0XFF242424))
                        ),
                      ),
                    ),
                    SizedBox(height: 26),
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
                      child: Center(child: Text('Save Changes',
                        style: TextStyle(fontSize: 16,
                            fontWeight: FontWeight.w400, color: AppColors.primaryColor0A,
                          fontFamily: 'Outfit-Regular'
                        ),)),
                    ),
                    SizedBox(height: 26),
                    Center(child: Text('Cancel', style: TextStyle(fontSize: 16,
                        fontWeight: FontWeight.w400, color: Color(0XFFFC6240),
                        fontFamily: 'Outfit-Regular'
                    ),

                    ))


                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}



class GradientBorderContainer extends StatelessWidget {
  const GradientBorderContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 48,
      child: Stack(
        children: [
          // Inner black container
          Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          // Gradient border overlay
          CustomPaint(
            painter: _GradientBorderPainter(),
            child: Container(),
          ),
        ],
      ),
    );
  }
}

class _GradientBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double radius = 8;
    double strokeWidth = 2;

    // Top border paint (black 45%)
    final topPaint = Paint()
      ..color = Colors.black.withOpacity(0.45)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    // Bottom, left, right gradient border paint
    final gradient = LinearGradient(
      colors: [Colors.black, Colors.orange],
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    );

    final borderPaint = Paint()
      ..shader = gradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(strokeWidth / 2, strokeWidth / 2,
          size.width - strokeWidth, size.height - strokeWidth),
      Radius.circular(radius),
    );

    // Draw top border separately
    canvas.drawLine(
        Offset(rect.left + radius, rect.top),
        Offset(rect.right - radius, rect.top),
        topPaint);

    // Draw left border
    canvas.drawLine(
        Offset(rect.left, rect.top + radius),
        Offset(rect.left, rect.bottom - radius),
        borderPaint);

    // Draw right border
    canvas.drawLine(
        Offset(rect.right, rect.top + radius),
        Offset(rect.right, rect.bottom - radius),
        borderPaint);

    // Draw bottom border
    canvas.drawLine(
        Offset(rect.left + radius, rect.bottom),
        Offset(rect.right - radius, rect.bottom),
        borderPaint);

    // Optional: draw corners for smoother effect
    final cornerPaint = borderPaint;
    // Bottom-left corner
    canvas.drawArc(
        Rect.fromCircle(center: Offset(rect.left + radius, rect.bottom - radius), radius: radius),
        3.14159, // start at 180°
        1.5708,  // sweep 90°
        false,
        cornerPaint);

    // Bottom-right corner
    canvas.drawArc(
        Rect.fromCircle(center: Offset(rect.right - radius, rect.bottom - radius), radius: radius),
        4.71239, // start at 270°
        1.5708,  // sweep 90°
        false,
        cornerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
