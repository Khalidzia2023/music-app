// import 'package:flutter/material.dart';
//
// class SignupLoginScreen extends StatefulWidget {
//   const SignupLoginScreen({super.key});
//
//   @override
//   State<SignupLoginScreen> createState() => _SignupLoginScreenState();
// }
//
// class _SignupLoginScreenState extends State<SignupLoginScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   int selectedRole = 0; // 0 = Listener, 1 = Artist
//   int currentStep = 1;  // 1/2/3 for steps inside signup
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xff0D0D0D),
//       body: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 10),
//
//             /// 🔥 MAIN TAB BAR → SIGN UP | LOGIN
//             Container(
//               height: 55,
//               margin: const EdgeInsets.symmetric(horizontal: 30),
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(color: Colors.grey.shade800),
//               ),
//               child: TabBar(
//                 controller: _tabController,
//                 indicator: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xffF37335), Color(0xffFDC830)],
//                   ),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 labelColor: Colors.white,
//                 unselectedLabelColor: Colors.grey,
//                 tabs: const [
//                   Tab(text: "Sign Up"),
//                   Tab(text: "Log In"),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// 🔥 TAB CONTENT
//             Expanded(
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   _buildSignupTab(),
//                   _buildLoginTab(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // -------------------------------
//   // SIGNUP TAB
//   // -------------------------------
//   Widget _buildSignupTab() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("Choose your role",
//               style: TextStyle(color: Colors.white, fontSize: 16)),
//           const SizedBox(height: 12),
//
//           /// 🔥 ROLE SELECTOR → Artist / Listener
//           Row(
//             children: [
//               _roleCard(
//                 title: "I'm a listener",
//                 subtitle: "Discover music",
//                 icon: Icons.headphones,
//                 isSelected: selectedRole == 0,
//                 onTap: () => setState(() => selectedRole = 0),
//               ),
//               const SizedBox(width: 12),
//               _roleCard(
//                 title: "I'm an artist",
//                 subtitle: "Share your music",
//                 icon: Icons.mic,
//                 isSelected: selectedRole == 1,
//                 onTap: () => setState(() => selectedRole = 1),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 20),
//           _buildStepContent(),
//         ],
//       ),
//     );
//   }
//
//   // -------------------------------
//   // LOGIN TAB
//   // -------------------------------
//   Widget _buildLoginTab() {
//     return Center(
//       child: Text(
//         "Login Screen UI (You can build later)",
//         style: TextStyle(color: Colors.white70, fontSize: 18),
//       ),
//     );
//   }
//
//   // -------------------------------
//   // ROLE CARD WIDGET
//   // -------------------------------
//   Widget _roleCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           height: 120,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             gradient: isSelected
//                 ? const LinearGradient(
//               colors: [Color(0xffF37335), Color(0xffFDC830)],
//             )
//                 : null,
//             color: isSelected ? null : const Color(0xff1A1A1A),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: isSelected ? Colors.transparent : Colors.grey.shade800,
//               width: 1,
//             ),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Icon(icon, color: Colors.white),
//               const Spacer(),
//               Text(title,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600)),
//               Text(subtitle,
//                   style: const TextStyle(color: Colors.white54, fontSize: 13)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // -------------------------------
//   // STEPWISE CONTENT (1/3, 2/3, 3/3)
//   // -------------------------------
//   Widget _buildStepContent() {
//     switch (currentStep) {
//       case 1:
//         return _step1();
//       case 2:
//         return _step2();
//       case 3:
//         return _step3();
//       default:
//         return _step1();
//     }
//   }
//
//   // -------------------------------
//   // STEP 1 → BASIC INFO
//   // -------------------------------
//   Widget _step1() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Let’s Get Started 1/3",
//             style: TextStyle(color: Colors.white, fontSize: 15)),
//
//         const SizedBox(height: 20),
//
//         _inputField("Role"),
//         const SizedBox(height: 12),
//         _inputField("Email"),
//         const SizedBox(height: 12),
//         _inputField("Password"),
//
//         const SizedBox(height: 20),
//
//         _nextButton(),
//       ],
//     );
//   }
//
//   // -------------------------------
//   // STEP 2 → CONNECT WALLETS
//   // -------------------------------
//   Widget _step2() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Connect Wallet 2/3",
//             style: TextStyle(color: Colors.white, fontSize: 15)),
//         const SizedBox(height: 20),
//
//         _walletButton("Wallet Connect", Icons.account_balance_wallet),
//         const SizedBox(height: 12),
//         _walletButton("MetaMask", Icons.extension),
//         const SizedBox(height: 12),
//         _walletButton("All Wallets", Icons.apps),
//
//         const SizedBox(height: 20),
//         _nextButton(),
//       ],
//     );
//   }
//
//   // -------------------------------
//   // STEP 3 → VERIFICATION
//   // -------------------------------
//   Widget _step3() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Get Verified 3/3",
//             style: TextStyle(color: Colors.white, fontSize: 15)),
//         const SizedBox(height: 20),
//
//         _walletButton("Get verified with TikTok", Icons.verified),
//         const SizedBox(height: 12),
//         _walletButton("Get verified with X", Icons.shield),
//
//         const SizedBox(height: 20),
//         _nextButton(isLast: true)
//       ],
//     );
//   }
//
//   // -------------------------------
//   // UI ELEMENTS
//   // -------------------------------
//   Widget _inputField(String label) {
//     return TextField(
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: const Color(0xff1A1A1A),
//         hintText: label,
//         hintStyle: const TextStyle(color: Colors.grey),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: Colors.grey.shade800),
//         ),
//       ),
//     );
//   }
//
//   Widget _walletButton(String title, IconData icon) {
//     return Container(
//       height: 55,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: const Color(0xff1A1A1A),
//         border: Border.all(color: Colors.grey.shade800),
//       ),
//       child: Row(
//         children: [
//           const SizedBox(width: 12),
//           Icon(icon, color: Colors.white),
//           const SizedBox(width: 12),
//           Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
//         ],
//       ),
//     );
//   }
//
//   Widget _nextButton({bool isLast = false}) {
//     return GestureDetector(
//       onTap: () {
//         if (!isLast) {
//           if (currentStep < 3) {
//             setState(() => currentStep++);
//           }
//         }
//       },
//       child: Container(
//         height: 55,
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xffF37335), Color(0xffFDC830)],
//           ),
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Center(
//           child: Text(
//             isLast ? "Finish" : "Next Step",
//             style: const TextStyle(
//                 color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
//           ),
//         ),
//       ),
//     );
//   }
// }
