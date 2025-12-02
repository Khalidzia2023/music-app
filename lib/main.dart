import 'package:air_app/presentation/view/artist_coins/artist_coins.dart';
import 'package:air_app/presentation/view/artist_page/artist_page.dart';
import 'package:air_app/presentation/view/explore_screens/explore_screen.dart';
import 'package:air_app/presentation/view/favourite_artists/favourite_artists.dart';
import 'package:air_app/presentation/view/library_screen/library_screen.dart';
import 'package:air_app/presentation/view/library_screen/my_library.dart';
import 'package:air_app/presentation/view/messages_screens/messages_screens.dart';
import 'package:air_app/presentation/view/new_release/new_release.dart';
import 'package:air_app/presentation/view/onBoarding_screens/onboarding_artists.dart';
import 'package:air_app/presentation/view/password_screens/change_password.dart';
import 'package:air_app/presentation/view/profile_screen/edit_profile.dart';
import 'package:air_app/presentation/view/profile_screen/profile_screen.dart';
import 'package:air_app/presentation/view/reward_screen/reward_screen.dart';
import 'package:air_app/presentation/view/settings_screen/settings_screen.dart';
import 'package:air_app/presentation/view/signup_listener/signup_listener.dart';
import 'package:air_app/presentation/view/signup_listener/temp_listener.dart';
import 'package:air_app/presentation/view/wallet_screen/wallet_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: OnBoardingView(),
      home: TempListenerView(),
    );
  }
}





