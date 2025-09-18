import 'package:bold_driver/features/home/view/acceptance_rate.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TabviewAcceptance extends StatefulWidget {
  const TabviewAcceptance({super.key});

  @override
  State<TabviewAcceptance> createState() => _TabviewAcceptanceState();
}

class _TabviewAcceptanceState extends State<TabviewAcceptance> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
    return const DefaultTabController(
      initialIndex: 1,
      length: 3,
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            left: 16.0,
            right: 16.0,
            bottom: 16.0,
          ),
          child: TabBar(
            unselectedLabelStyle: TextStyle(
              color: Color(0xFF777777),
              fontSize: 16,
              fontFamily: 'Open',
              fontVariations: <FontVariation>[
                FontVariation('wght', 400.0),
              ],
            ),
            labelStyle: TextStyle(
              color: Color(0xFF18C4B8),
              fontSize: 16,
              fontFamily: 'Open',
              fontVariations: <FontVariation>[FontVariation('wght', 700.0)],
            ),
            dividerHeight: 0,
            tabs: [
              Tab(text: "Hours"),
              Tab(text: "Rides"),
              Tab(text: "Cancels"),
            ],
            unselectedLabelColor: Colors.grey,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorColor: Color(0xff18C4B8),
          ),
        ),
        appBar: ScreensAppbar(title: 'Acceptance Rate'),
        // appBar: PreferredSize(
        //   preferredSize: const Size.fromHeight(kToolbarHeight),
        //   child: Align(
        //     alignment: Alignment.center,
        //     child: Padding(
        //       padding: const EdgeInsets.only(
        //         top: 52.0,
        //         left: 16.0,
        //       ),
        //       child: Row(
        //         children: [
        //           GestureDetector(
        //             onTap: () {
        //               Navigator.pop(context);
        //             },
        //             child: Container(
        //               width: 54,
        //               height: 54,
        //               padding: const EdgeInsets.all(12),
        //               decoration: ShapeDecoration(
        //                 color: Colors.white,
        //                 shape: RoundedRectangleBorder(
        //                   side: const BorderSide(
        //                       width: 1, color: Color(0xFFDDDDDD)),
        //                   borderRadius: BorderRadius.circular(68),
        //                 ),
        //               ),
        //               child: const Icon(Icons.arrow_back_ios_rounded),
        //             ),
        //           ),
        //           const Spacer(),
        //           const Text(
        //             'Acceptance Rate',
        //             textAlign: TextAlign.center,
        //             style: TextStyle(
        //                 color: Colors.black,
        //                 fontSize: 20,
        //                 fontFamily: 'Red Hat Display',
        //                 fontVariations: <FontVariation>[
        //                   FontVariation('wght', 700.0),
        //                 ]),
        //           ),
        //           const Spacer(),
        //         ],
        //       ),
        //     ),
        //   ),
        // ),
        body: TabBarView(
          children: [
            AcceptanceRate(),
            AcceptanceRate(),
            AcceptanceRate(),
          ],
        ),
      ),
    );
  }
}
