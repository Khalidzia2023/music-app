import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

class WalletScreenView extends StatefulWidget {
  const WalletScreenView({super.key});

  @override
  State<WalletScreenView> createState() => _WalletScreenViewState();
}

class _WalletScreenViewState extends State<WalletScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF0A0A0A),

      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 18,)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [

            Row(
              children: [
                Text(
                  "My ",
                  style: TextStyle(fontSize: 22, color: Color(0XFFACACAC)),
                ),
                Text(
                  " Wallet",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),

              ],
            ),
            SizedBox(height: 20,),


            Image.asset(AppImages.tempMoneyImg, scale: 4,),

            SizedBox(height: 20,),
            Row(
              children: [
                Text(
                  " Assets",
                  style: TextStyle(fontSize: 22, color: Colors.white, fontFamily: 'Outfit-Regular'),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 16,
                  children: [

                    Image.asset(AppIcons.buyBtnIcon, scale: 4,),
                    Image.asset(AppIcons.sellBtnIcon, scale: 4,),
                  ],
                )
              ],
            ),
            SizedBox(height: 20,),
            // Container(
            //   width: 335,
            //   decoration: BoxDecoration(
            //     color: AppColors.backgroundColor,
            //     borderRadius: BorderRadius.circular(8)
            //   ),
            //   child: ListTile(
            //     leading: Container(
            //       height: 48,width: 48,
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //           image: DecorationImage(image: AssetImage(AppImages.tempLightImg, ), fit: BoxFit.fill)
            //       ),
            //     ),
            //     title: Text('Cash', style: TextStyle(color: Colors.white),),
            //     subtitle: Text('\$USDT', style: TextStyle(color: Colors.white),),
            //     trailing: Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         Text('\$0.00', style: TextStyle(color: Colors.white),),
            //         SizedBox(width: 12,),
            //         Icon(Icons.chevron_right, color: Colors.deepOrange,)
            //       ],
            //     ),
            //   ),
            // ),

            Image.asset(AppImages.tempCashImg, scale: 4,),
            SizedBox(height: 10,),
            // Container(
            //   width: 335,
            //   decoration: BoxDecoration(
            //       color: AppColors.backgroundColor,
            //       borderRadius: BorderRadius.circular(8)
            //   ),
            //   child: ListTile(
            //     leading: Container(
            //       height: 48,width: 48,
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //         image: DecorationImage(image: AssetImage(AppImages.tempLightImg, ), fit: BoxFit.fill)
            //       ),
            //     ),
            //     title: Text('Audius coin', style: TextStyle(color: Colors.white),),
            //     subtitle: Text('0 \$AUDIO', style: TextStyle(color: Colors.white),),
            //     trailing: Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         Text('\$0.0395', style: TextStyle(color: Colors.white),),
            //         SizedBox(width: 12,),
            //         Icon(Icons.chevron_right, color: Colors.deepOrange,)
            //       ],
            //     ),
            //   ),
            // ),

            Image.asset(AppImages.tempLightCard, scale: 4,),
            SizedBox(height: 10,),


            Image.asset(AppImages.tempArtistImg, scale: 4,),
          ],
        ),
      ),
    );
  }
}
