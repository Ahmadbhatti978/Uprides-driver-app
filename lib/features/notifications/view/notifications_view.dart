import 'package:bold_driver/features/notifications/view/all_notification_view.dart';
import 'package:bold_driver/features/notifications/view/boldnotification_view.dart';
import 'package:bold_driver/features/notifications/view/messagenotification_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../util/image_assets.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Image(
                image: AssetImage(appBarBackArrow),
              ),
            ),
          ),
          title: Text(
            'Notifications'.tr,
            style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Red Hat Display',
                fontVariations: <FontVariation>[
                  FontVariation('wght', 700.0),
                ]),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60.0),
            child: Column(
              children: [
                SizedBox(height: 12),
                TabBar(
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  indicatorColor: Color(0xFF18C4B8),
                  labelColor: Colors.black,
                  unselectedLabelColor: Color(0xFF777777),
                  isScrollable: true,
                  unselectedLabelStyle: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 400.0),
                    ],
                  ),
                  labelStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                  tabs: [
                    Tab(
                      text: 'All'.tr,
                    ),
                    Tab(
                      text: 'Message'.tr,
                    ),
                    // Tab(
                    //   text: 'Bold'.tr,
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: const TabBarView(children: [
          AllNotificationView(),
          MessagenotificationView(),
          // BoldnotificationView(),
        ]),
      ),
    );
  }
}
