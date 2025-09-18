import 'package:bold_driver/features/home/view/current_earning.dart';
import 'package:bold_driver/features/ride/view/earned_this_week.dart';
import 'package:bold_driver/features/help/view/help_driver_view.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/view/home.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../util/connectivity/connectivity_wrapper_widget.dart';

class HomeBottomNavigationView extends StatelessWidget {
  const HomeBottomNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.put(HomeController());

    final List<Widget> _screens = [
      Home(),
      const CurrentEarning(),
      const EarnedThisWeek(),
      const HelpDriverView(),
    ];

    return Obx(
      () => WillPopScope(
        onWillPop: () async {
          if (homeController.selectedIndex.value != 0) {
            homeController.selectedIndex.value = 0;
            return false;
          } else {
            return true;
          }
        },
        child: ConnectivityBannerWrapper(
          child: Scaffold(
            body: IndexedStack(
              index: homeController.selectedIndex.value,
              children: _screens,
            ),
            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: Colors.white,
              selectedItemColor: Colors.black,
              selectedLabelStyle: const TextStyle(
                color: Colors.black,
                fontFamily: "Open",
                fontSize: 14,
                fontVariations: <FontVariation>[FontVariation('wght', 700.0)],
              ),
              unselectedLabelStyle: const TextStyle(
                color: Color(0xFF777777),
                fontFamily: "Open",
                fontSize: 14,
                fontVariations: <FontVariation>[FontVariation('wght', 400.0)],
              ),
              type: BottomNavigationBarType.fixed,
              currentIndex: homeController.selectedIndex.value,
              onTap: (index) {
                homeController.changeIndex(index);
              },
              items: [
                BottomNavigationBarItem(
                    icon: SvgPicture.asset(homeIcon),
                    activeIcon: Icon(Icons.home),
                    label: 'Home'.tr),
                BottomNavigationBarItem(
                    icon: SvgPicture.asset(earningBottomIcon),
                    activeIcon: SvgPicture.asset(activeEarningBottomIcon),
                    label: 'Earnings'.tr),
                BottomNavigationBarItem(
                    icon: SvgPicture.asset(clock),
                    activeIcon: SvgPicture.asset(activeClock),
                    label: 'Rides'.tr),
                BottomNavigationBarItem(
                    icon: Icon(Icons.help_outline),
                    activeIcon: SvgPicture.asset(activeHelp),
                    label: 'Help'.tr),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
