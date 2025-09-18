import 'package:flutter/material.dart';

class BoldnotificationView extends StatelessWidget {
  const BoldnotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF3F3F3),
      body: Padding(
        padding: EdgeInsets.only(
          top: 20.0,
          left: 16.0,
          right: 16.0,
        ),
        child: Column(
          children: [
            Text(
              'Today',
              style: TextStyle(
                color: Color(0xFF777777),
                fontSize: 14,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 400.0),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
