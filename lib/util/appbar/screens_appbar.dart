import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/logout_dialog_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreensAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool? isColor;
  final bool? showBackArrow;
  final bool? gobackLoader;
  final Color? color;
  final bool? showLogoutDialog;
  final PreferredSizeWidget? bottomTabBar;

  const ScreensAppbar(
      {super.key,
      required this.title,
      this.bottomTabBar,
      this.isColor = false,
      this.showBackArrow = true,
      this.gobackLoader = false,
      this.showLogoutDialog = false,
      this.color});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: isColor == true ? color : Colors.white,
      bottom: bottomTabBar,
      backgroundColor: isColor == true ? color : Colors.white,
      automaticallyImplyLeading: showBackArrow ?? false,
      leading: showBackArrow == false
          ? null
          : Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: GestureDetector(
                onTap: () {
                  print('pressed & showLogoutDialog: $showLogoutDialog');
                  if (gobackLoader == true) {
                  } else if (showLogoutDialog == true) {
                    LogoutDialogAuth.show(Get.context!);
                  } else {
                    Get.back();
                  }
                },
                child: const Image(
                  image: AssetImage(appBarBackArrowTrans),
                ),
              ),
            ),
      title: title.isNotEmpty
          ? Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: isColor == true ? Colors.white : Colors.black,
                  fontSize: 20,
                  fontFamily: 'Red Hat Display',
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 700.0),
                  ]),
            )
          : null,
      centerTitle: true,
    );
  }
}
