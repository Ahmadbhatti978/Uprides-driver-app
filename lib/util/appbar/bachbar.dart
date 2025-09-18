import 'package:bold_driver/util/consts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BackBar extends StatelessWidget implements PreferredSizeWidget {
  const BackBar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Gap(horizontalSpacing - 5),
          IconButton.filledTonal(
              onPressed: () => Navigator.pop(context),

              //   style: IconButton.styleFrom(foregroundColor: Colors.black),
              icon: const Icon(Icons.arrow_back_ios_rounded)),
        ],
      ),
    );
  }
}
