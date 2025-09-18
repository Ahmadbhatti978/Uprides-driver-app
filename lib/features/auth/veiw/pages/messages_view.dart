import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class MessagesView extends StatefulWidget {
  const MessagesView({super.key});

  @override
  State<MessagesView> createState() => _MessagesViewState();
}

TextEditingController _messageController = TextEditingController();

class _MessagesViewState extends State<MessagesView> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      appBar: const ScreensAppbar(title: 'Messages'),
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
      //               child: SvgPicture.asset(backArrow),
      //             ),
      //           ),
      //           const Spacer(),
      //           const Text(
      //             'Messages',
      //             textAlign: TextAlign.center,
      //             style: TextStyle(
      //               color: Colors.black,
      //               fontSize: 20,
      //               fontFamily: 'Red Hat Display',
      //               fontVariations: <FontVariation>[
      //                 FontVariation('wght', 700.0)
      //               ],
      //             ),
      //           ),
      //           const Spacer(),
      //         ],
      //       ),
      //     ),
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.only(top: 32, bottom: 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Text(
                      'Newest',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 600.0)
                        ],
                      ),
                    ),
                    const Gap(24),
                    const Text(
                      'Archived',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 400.0)
                        ],
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(searchhelp)
                  ],
                ),
              ),
              const Gap(32),
              ListTile(
                leading: Image.asset(
                  demoImage,
                  width: 40,
                  height: 40,
                ),
                title: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Angel Dias',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 600.0)
                        ],
                      ),
                    ),
                    Text(
                      'Today 04:13pm',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 400.0)
                        ],
                      ),
                    ),
                  ],
                ),
                subtitle: const Text(
                  'Hello where are yo....',
                  style: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
              ),
              const Gap(10),
              ListTile(
                leading: Image.asset(
                  demoImage,
                  width: 40,
                  height: 40,
                ),
                title: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Angel Dias',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 600.0)
                        ],
                      ),
                    ),
                    Text(
                      'Today 04:13pm',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 400.0)
                        ],
                      ),
                    ),
                  ],
                ),
                subtitle: const Text(
                  'Hello where are yo....',
                  style: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
