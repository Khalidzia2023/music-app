import 'package:air_app/presentation/constant/app_colors.dart';
import 'package:air_app/presentation/view/library_screen/my_library.dart';
import 'package:flutter/material.dart';

import '../../constant/app_assets.dart';

// class LibraryScreenView extends StatefulWidget {
//   const LibraryScreenView({super.key});
//
//   @override
//   State<LibraryScreenView> createState() => _LibraryScreenViewState();
// }
//
// class _LibraryScreenViewState extends State<LibraryScreenView> {
//
//   final List<String> title = [
//     'Trending',
//     'New Releas...',
//     'For You',
//     'Trending',
//     'Trending',
//     'New Releas...',
//     'Trending',
//     'New Releas...',
//     'For You',
//     'Trending',
//
//   ];
//
//   // int _selectedIndex = 0;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primaryColor0A,
//
//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           children: [
//             Expanded(
//               child: GridView.builder(
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                     childAspectRatio: 1.4,
//                     crossAxisSpacing: 16,
//                     mainAxisSpacing: 16,
//                   ),
//                 itemBuilder: (context, index) {
//                   return GestureDetector(
//                     onTap: (){
//                       Navigator.push(context, MaterialPageRoute(builder: (context)
//                       => MyLibraryScreenView() ));
//                     },
//                     child: Container(
//                       height: 120,
//                       width: 160,
//                       padding: EdgeInsets.all(8), // optional padding
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(8),
//                         color: Color(0XFF242323),
//                         border: Border(
//                           left: BorderSide(color: Color(0XFFFC6240)),
//                           right: BorderSide(color: Color(0XFFFC6240)),
//                           bottom: BorderSide(color: Color(0XFFFC6240)),
//                         ),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.end, // push content to bottom
//                         crossAxisAlignment: CrossAxisAlignment.start, // align text left
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 10),
//                             child: Text(
//                               title[index],
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w500,
//                                 fontFamily: 'Outfit-Regular'
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//
//
//               ),
//             ),
//           ],
//         ),
//       )
//       );
//   }
// }

/// new


class LibraryScreenView extends StatefulWidget {
  final VoidCallback? onLibraryTap;

  const LibraryScreenView({super.key, this.onLibraryTap});

  @override
  State<LibraryScreenView> createState() => _LibraryScreenViewState();
}

class _LibraryScreenViewState extends State<LibraryScreenView> {
  final List<String> title = [
    'Trending',
    'New Releas...',
    'For You',
    'Trending',
    'Trending',
    'New Releas...',
    'Trending',
    'New Releas...',
    'For You',
    'Trending',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor0A,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: title.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Replace the screen inside tab
                if (widget.onLibraryTap != null) {
                  widget.onLibraryTap!();
                }
              },
              child: Container(
                height: 120,
                width: 160,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0XFF242323),
                  border: const Border(
                    left: BorderSide(color: Color(0XFFFC6240)),
                    right: BorderSide(color: Color(0XFFFC6240)),
                    bottom: BorderSide(color: Color(0XFFFC6240)),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        title[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Outfit-Regular',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}



