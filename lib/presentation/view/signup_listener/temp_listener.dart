import 'package:air_app/presentation/view/signup_listener/signup_listener.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';
import '../../constant/app_colors.dart';
import '../onBoarding_screens/onboarding_artists.dart';
import '../onBoarding_screens/onboarding_steps.dart' hide GradientDotStepper;
import '../widgets/border_gradient.dart';
import '../widgets/gradient_text.dart';

class TempListenerView extends StatefulWidget {
  const TempListenerView({super.key});

  @override
  State<TempListenerView> createState() => _TempListenerViewState();
}

class _TempListenerViewState extends State<TempListenerView> {
  String? loginRole = "Listener";      // << DEFAULT SELECTED
  String? signUpRole = "Listener";

  int _currentStep = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,
      body: DefaultTabController(
        length: 2,
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Image.asset(AppIcons.appLogoIcon, scale: 4),
                const SizedBox(height: 16),
            
                // MAIN WHITE CONTAINER
                Container(
                  height: 680,
                  width: 335,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.backgroundColor),
                  child: Column(
                    children: [
                      // TAB BAR
                      Container(
                        alignment: Alignment.topCenter,
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        child: const TabBar(
                          padding: EdgeInsets.zero,
                          dividerColor: Colors.transparent,
                          indicatorPadding: EdgeInsets.zero,
                          indicatorColor: Colors.transparent,
                          labelPadding: EdgeInsets.symmetric(horizontal: 40),
                          labelStyle: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                          unselectedLabelColor: Colors.grey,
                          tabs: [
                            _GradientLabel("Sign Up", 0),
                            _GradientLabel("Log In", 1),
                          ],
                        ),
                      ),
            
                      // TAB CONTENT
                      Expanded(
                        child: TabBarView(
                          children: [
                            /// ----------------------------
                            ///     SIGN UP TAB
                            /// ----------------------------
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Choose your role',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'You can always switch or add an Artist account later',
                                    style: TextStyle(
                                        color: AppColors.greyColor68,
                                        fontSize: 12),
                                  ),
                                  const SizedBox(height: 16),
            
                                  // ROLE SELECTION
                                  Row(
                                    spacing: 16,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          setState(() => signUpRole = "Listener");
                                        },
                                        child: _RoleContainer(
                                          icon: AppIcons.whiteHeadPhoneIcon,
                                          title: "I'm a listener",
                                          subtitle:
                                          "Discover music and earn tokens",
                                          isSelected: signUpRole == "Listener",
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          setState(() => signUpRole = "Artist");
                                        },
                                        child: _RoleContainer(
                                          icon: AppIcons.whiteMusicIcon,
                                          title: "I'm an artist",
                                          subtitle: "Share your music\nand grow",
                                          isSelected: signUpRole == "Artist",
                                        ),
                                      ),
                                    ],
                                  ),
            
                                  // CONTENT BASED ON ROLE
                                  if (signUpRole == "Listener") _listenerSignUpContent(),
                                  if (signUpRole == "Artist") _artistSignUpContent(),
                                ],
                              ),
                            ),
            
                            /// ----------------------------
                            ///     LOGIN TAB
                            /// ----------------------------
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Choose your role',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'You can always switch or add an Artist account later',
                                    style: TextStyle(
                                        color: AppColors.greyColor68,
                                        fontSize: 12),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    spacing: 16,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          setState(() => loginRole = "Listener");
                                        },
                                        child: _RoleContainer(
                                          icon: AppIcons.whiteHeadPhoneIcon,
                                          title: "I'm a listener",
                                          subtitle:
                                          "Discover music and earn tokens",
                                          isSelected: loginRole == "Listener",
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          setState(() => loginRole = "Artist");
                                        },
                                        child: _RoleContainer(
                                          icon: AppIcons.whiteMusicIcon,
                                          title: "I'm an artist",
                                          subtitle: "Share your music\nand grow",
                                          isSelected: loginRole == "Artist",
                                        ),
                                      ),
                                    ],
                                  ),
                                  // CONTENT BASED ON ROLE
                                  if (loginRole == "Listener") _listenerLoginContent(),
                                  if (loginRole == "Artist") _artistLoginContent(),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------
  // LISTENER SPECIFIC CONTENT
  // ------------------------
  Widget _listenerSignUpContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text('Connect wallet', style: TextStyle(
            color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
        ),),
        SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.walletIcon),
            title:  Text('wallet connect', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.walletIcon),
            title:  Text('trust wallet', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.metaMaskIcon),
            title:  Text('MetaMask', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.allWalletIcon),
            title:  Text('all wallets', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
            trailing: Container(
              height: 24,
              width: 36,
              margin: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: LinearGradient(colors: [
                    Color(0XFFFC6240),
                    Color(0XFFF0BD00),
                  ])
              ),
              child: Center(
                child: Text('43+', style: TextStyle(color: Colors.black),),
              ),
            ),
          ),
        ),

        SizedBox(height: 20),
        Container(
          height: 43,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Color(0XFFFC6240)),
            gradient: LinearGradient(colors: [
              AppColors.gradientColor40,
              AppColors.gradientColorD00

            ]),

          ),
          child: Center(
            child: Text('Signup', style: TextStyle(
                color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
            ),
            ),
          ),
        ),
        SizedBox(height: 20),

        Text(
          textAlign: TextAlign.center,
          'By clicking continue, you confirm that you have read and agree to our Terms of Service and Privacy Policy.', style: TextStyle(
            color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
        ),),

      ],
    );
  }
  Widget _listenerLoginContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text('Connect wallet', style: TextStyle(
            color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
        ),),
        SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.walletIcon),
            title:  Text('wallet connect', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.walletIcon),
            title:  Text('trust wallet', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.metaMaskIcon),
            title:  Text('MetaMask', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.allWalletIcon),
            title:  Text('all wallets', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
            trailing: Container(
              height: 24,
              width: 36,
              margin: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: LinearGradient(colors: [
                    Color(0XFFFC6240),
                    Color(0XFFF0BD00),
                  ])
              ),
              child: Center(
                child: Text('43+', style: TextStyle(color: Colors.black),),
              ),
            ),
          ),
        ),

        SizedBox(height: 20),
        Container(
          height: 43,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Color(0XFFFC6240)),
            gradient: LinearGradient(colors: [
              AppColors.gradientColor40,
              AppColors.gradientColorD00

            ]),

          ),
          child: Center(
            child: Text('Login', style: TextStyle(
                color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
            ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _artistSignUpContent() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Stepper
            GradientDotStepper(
              currentStep: _currentStep,
              totalSteps: 3,
              onTap: (step) {
                setState(() {
                  _currentStep = step;
                });
              },
            ),

            const SizedBox(height: 20),

            // Dynamic Step UI
            if (_currentStep == 1) _step1(),
            if (_currentStep == 2) _step2(),
            if (_currentStep == 3) _step3(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _artistLoginContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24,),
        const Text(
          'Nick',
          style: TextStyle(
              color: Color(0XFFACACAC),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFamily: 'Outfit-Regular'
          ),

        ),
        const SizedBox(height: 12),
        TextFormField(
          style: TextStyle(color: Color(0XFF717680)),
          decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0XFF686868)),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0XFF686868)),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0XFF686868)),
                borderRadius: BorderRadius.circular(8),
              ),
              hintText: 'Express Yourself',
              hintStyle: TextStyle(
                  color: Color(0XFF717680),
                  fontSize: 14,
                  fontFamily: 'Outfit-Regular'
              ),
              isDense: true
          ),
        ),
        SizedBox(height: 24,),
        const Text(
          'Password',
          style: TextStyle(
              color: Color(0XFFACACAC),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFamily: 'Outfit-Regular'
          ),

        ),
        const SizedBox(height: 12),
        TextFormField(
          style: TextStyle(color: Color(0XFF717680)),
          obscureText: true, // ← secure password
          obscuringCharacter: '*',
          decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0XFF686868)),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0XFF686868)),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0XFF686868)),
                borderRadius: BorderRadius.circular(8),
              ),
              hintText: '***********',
              hintStyle: TextStyle(
                  color: Color(0XFF717680),
                  fontSize: 14,
                  fontFamily: 'Outfit-Regular'
              ),
              isDense: true
          ),
        ),

        SizedBox(height: 20),
        GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => OnBoardingContinueView()));
          },
          child: Container(
            height: 43,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: Color(0XFFFC6240)),
              gradient: LinearGradient(colors: [
                AppColors.gradientColor40,
                AppColors.gradientColorD00

              ]),

            ),
            child: Center(
              child: Text('Login', style: TextStyle(
                  color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
              ),
              ),
            ),
          ),
        ),
      ],
    );
  }


  ///

  Widget _customField(String hint, {bool isPassword = false}) {
    return TextFormField(
      style: const TextStyle(color: Color(0XFF717680)),
      obscureText: isPassword,
      obscuringCharacter: "*",
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0XFF717680), fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0XFF686868)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0XFF686868)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0XFF686868)),
        ),
        isDense: true,
      ),
    );
  }

  Widget _step1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text("Lets get started ", style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(width: 12),
            const Text("1/3", style: TextStyle(color: Color(0XFF717680), fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 12),
        const Text("Nick", style: TextStyle(color: Color(0xFFACACAC), fontSize: 12)),
        const SizedBox(height: 12),
        _customField("Express Yourself"),

        const SizedBox(height: 16),
        const Text("Email", style: TextStyle(color: Color(0xFFACACAC), fontSize: 12)),
        const SizedBox(height: 12),
        _customField("Your Email"),

        const SizedBox(height: 16),
        const Text("Password", style: TextStyle(color: Color(0xFFACACAC), fontSize: 12)),
        const SizedBox(height: 12),
        _customField("***********", isPassword: true),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () {
            setState(() {
              if (_currentStep < 2) {
                _currentStep++;          // go to next step
              } else {
                print("Submit form here");
              }
            });
          },
          child: Container(
            height: 43,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              gradient: LinearGradient(
                colors: [
                  AppColors.gradientColor40,
                  AppColors.gradientColorD00,
                ],
              ),
              border: Border.all(color: const Color(0XFFFC6240)),
            ),
            child: Center(
              child: Text(
                _currentStep < 2 ? 'Next Step' : 'Finish',
                style: TextStyle(
                  color: AppColors.primaryColor0A,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Outfit-Regular',
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Terms Text
        const Text(
          textAlign: TextAlign.center,
          'By clicking continue, you confirm that you agree to our Terms of Service & Privacy Policy.',
          style: TextStyle(color: Color(0XFFCECECE), fontSize: 12),
        ),
      ],
    );
  }

  Widget _step2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Text('Connect wallet', style: TextStyle(
                color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
            ),),
            SizedBox(width: 10),
            Text('2/3', style: TextStyle(
                color: Color(0XFF717680), fontSize: 14, fontWeight: FontWeight.w500
            ),),


          ],
        ),
        SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.walletIcon),
            title:  Text('wallet connect', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.metaMaskIcon),
            title:  Text('MetaMask', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
          ),
        ),
        SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                )
              ]
          ),
          child: ListTile(
            contentPadding: EdgeInsetsGeometry.zero,
            dense: true,
            leading: Image.asset(AppIcons.allWalletIcon),
            title:  Text('all wallets', style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
            ),),
            trailing: Container(
              height: 24,
              width: 36,
              margin: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: LinearGradient(colors: [
                    Color(0XFFFC6240),
                    Color(0XFFF0BD00),
                  ])
              ),
              child: Center(
                child: Text('43+', style: TextStyle(color: Colors.black),),
              ),
            ),
          ),
        ),

        SizedBox(height: 20),
        Container(
          height: 43,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Color(0XFFFC6240)),
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.gradientColorD00,
                  AppColors.gradientColor40,


                ]),

          ),
          child: Center(
            child: Text('Sign Up', style: TextStyle(
                color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
            ),
            ),
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            setState(() {
              if (_currentStep < 3) {
                _currentStep++;          // go to next step
              } else {
                print("Submit form here");
              }
            });
          },
          child: Container(
            height: 43,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              border: GradientBoxBorder(
                width: 1,
                gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Color(0XFFF0BD00),
                      Color(0XFFFC6240),
                    ]),),
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0XFF161616),
                    Color(0XFF460E02),


                  ]),

            ),
            child: Center(
              child: GradientText(
                  text: 'Sign up', style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Outfit-Regular'
              ),
                  gradient: LinearGradient(
                      colors: [
                        Color(0XFFFC6240),
                        Color(0XFFF0BD00),
                      ])),
            ),
          ),
        )
      ],
    );
  }

  Widget _step3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Text('Got verified', style: TextStyle(
                color: Color(0XFFFAFAFA), fontSize: 14, fontWeight: FontWeight.w500
            ),),
            SizedBox(width: 10),
            Text('3/3', style: TextStyle(
                color: Color(0XFF717680), fontSize: 14, fontWeight: FontWeight.w500
            ),),


          ],
        ),
        SizedBox(height: 12),
        Container(
          height: 48,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                ),
                BoxShadow(
                    offset: Offset(0, -2),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 0

                ),
              ]
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Image.asset(AppIcons.tiktokIconImg, scale: 6,),
              SizedBox(width: 12),
              Text('Got verified with TikTok', style: TextStyle(
                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
              ),),


            ],
          ),
        ),

        Container(
          height: 48,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color(0XFF686868)),
              boxShadow: [
                BoxShadow(
                    offset: Offset(0, 1),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 2

                ),
                BoxShadow(
                    offset: Offset(0, -2),
                    color: Color(0XFF0A0D12).withValues(alpha: .05),
                    blurRadius: 0

                ),
              ]
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Image.asset(AppIcons.twitterIconImg, scale: 6,),
              SizedBox(width: 12),
              Text('Got verified with X', style: TextStyle(
                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600
              ),),


            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 43,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Color(0XFFFC6240)),
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.gradientColorD00,
                  AppColors.gradientColor40,


                ]),

          ),
          child: Center(
            child: Text('Sign Up', style: TextStyle(
                color: AppColors.primaryColor0A, fontSize: 16, fontWeight: FontWeight.w400
            ),
            ),
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            setState(() {
              if (_currentStep < 3) {
                _currentStep++;          // go to next step
              } else {
                print("Submit form here");
              }
            });
          },
          child: Container(
            height: 43,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              border: GradientBoxBorder(
                width: 1,
                gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [

                      Color(0XFFF0BD00),
                      Color(0XFFFC6240),



                    ]),),
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0XFF161616),
                    Color(0XFF460E02),


                  ]),

            ),
            child: Center(
              child: GradientText(
                  text: 'Sign up', style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Outfit-Regular'
              ),
                  gradient: LinearGradient(
                      colors: [
                        Color(0XFFFC6240),
                        Color(0XFFF0BD00),
                      ])),
            ),
          ),
        )
      ],
    );
  }

}
// class _GradientLabel extends StatelessWidget {
//   final String text;
//   final int index;
//
//   const _GradientLabel(this.text, this.index);
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = DefaultTabController.of(context);
//
//     bool isSelected = controller.index == index;
//
//     return isSelected
//         ? Stack(
//       alignment: Alignment.center,
//       clipBehavior: Clip.none,
//       children: [
//         // TOP DROP SHADOW
//         Positioned(
//           top: -14,
//           child: Container(
//             width: 80,
//             height: 12,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Color(0XFF90402E),
//                   Color(0XFF161616),
//                 ],
//               ),
//             ),
//           ),
//         ),
//
//         // GRADIENT TEXT
//         ShaderMask(
//           shaderCallback: (bounds) =>
//               const LinearGradient(
//                 colors: [Color(0xFFFFB36B), Color(0xFFFF6A00)],
//               ).createShader(bounds),
//           child: Text(
//             text,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//             ),
//           ),
//         ),
//       ],
//     )
//         : Text(
//       text,
//       style: const TextStyle(
//         fontSize: 18,
//         color: Colors.grey,
//       ),
//     );
//   }
// }
///
class _GradientLabel extends StatelessWidget {
  final String text;
  final int index;
  const _GradientLabel(this.text, this.index);

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context)!;
    bool isSelected = controller.index == index;

    controller.addListener(() {
      (context as Element).markNeedsBuild();
    });

    return isSelected
        ? Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        // TOP DROP SHADOW
        Positioned(
          top: -14,
          child: Container(
            width: 80,
            height: 12,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0XFF90402E),
                  Color(0XFF161616),
                ],
              ),
            ),
          ),
        ),

        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFFFB36B), Color(0xFFFF6A00)],
          ).createShader(bounds),
          child: Text(
            text,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18),
          ),
        ),
      ],
    )
        : Text(
      text,
      style: const TextStyle(fontSize: 18, color: Colors.grey),
    );
  }
}

///

class _RoleContainer extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final bool isSelected;

  const _RoleContainer({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 146,
      width: 141,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: isSelected
              ? const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0XFFA9432C),
              Color(0XFF0A0D0A),
              Color(0XFF0A0D0A),
              Color(0XFF0A0A0A  ),
            ],
          )
              : null,
          border: isSelected
              ? GradientBoxBorder(
              width:1,
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0XFFF0BD00),
                    Color(0XFFFC6240),

                  ]))
              : null
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: isSelected
                    ? LinearGradient(colors: [
                  Color(0XFFFC6240),
                  Color(0XFFF0BD00),
                ])
                    : LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0XFF242424),
                    Color(0XFF242424),

                  ],
                ),
                // image: DecorationImage(image: AssetImage(icon), fit: BoxFit.fill)
              ),
              child: Image.asset(icon, scale: 4, color: isSelected ? Colors.black : Colors.white,),
            ),

            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 8),

            Text(
              subtitle,
              style: const TextStyle(
                  color: Color(0XFF535862),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Outfit-Regular'

              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget topDropShadow() {
    return Container(
      height: 12, // Total shadow height
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.25), // Thick at height 4px
            Colors.black.withOpacity(0.10),
            Colors.black.withOpacity(0.05),
            Colors.transparent,             // Ends at height 12
          ],
          stops: const [0.0, 0.33, 0.66, 1.0],
        ),
      ),
    );
  }

}



// edit here in screen and return the whole code