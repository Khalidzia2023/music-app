import 'package:air_app/presentation/constant/app_assets.dart';
import 'package:flutter/material.dart';


class TempCameronCardView extends StatefulWidget {
  const TempCameronCardView({super.key});

  @override
  State<TempCameronCardView> createState() => _TempCameronCardViewState();
}

class _TempCameronCardViewState extends State<TempCameronCardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF0A0A0A),

      body: Column(
        children: [
          ChatAppBarExample(),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0XFF161616),
            ),
            child: Column(
              children: [
                Container(
                  height: 4,
                  color: Color(0XFF0A0A0A),
                ),
                Image.asset(AppImages.tempFirstMsg, scale: 4,),
                SizedBox(height: 8),
                Image.asset(AppImages.tempSecondMsg, scale: 4,),
                SizedBox(height: 8),
                Image.asset(AppImages.tempThirdMsg, scale: 4,),
                SizedBox(height: 8),
                Image.asset(AppImages.tempFourMsg, scale: 4,),
                SizedBox(height: 20,),

              ],
            ),
          ),
          SizedBox(height: 20,),
          Image.asset(AppImages.tempWrittenMsgCard, scale: 4,),
        ],
      ),
    );
  }
}



class ChatAppBarExample extends StatelessWidget
    implements PreferredSizeWidget {
  const ChatAppBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0XFF161616),
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      title: Row(
        children: [
          /// ← Back Icon
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          ),

          /// Profile Image
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white24,
              image: const DecorationImage(
                image: AssetImage(AppImages.kaliGirlMsg, ), // your image here
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),

          /// Name + Last seen Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                "Cameron Williamson",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2),
              Text(
                "Last Seen Recently",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Sets the height same as normal AppBar
  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class TempNothingCardView extends StatefulWidget {
  const TempNothingCardView({super.key});

  @override
  State<TempNothingCardView> createState() => _TempNothingCardViewState();
}




class _TempNothingCardViewState extends State<TempNothingCardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF0A0A0A),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [



            GestureDetector(
                onTap:(){
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context) => TempCameronCardView()));
                },
                child: Image.asset(AppImages.tempNothingMsg, scale: 4,)),



          ],
        ),
      ),
    );
  }
}


