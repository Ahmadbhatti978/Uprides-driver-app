import 'package:flutter/material.dart';

class LocationBanner extends StatelessWidget {
  final String message;
  final VoidCallback openSystemLocationSettings;

  const LocationBanner({super.key, required this.message, required this.openSystemLocationSettings});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: MaterialBanner(
        content:  Text(
          message,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontFamily: 'Red Hat Display',
            fontVariations: [FontVariation('wght', 600.0)],
          ),
        ),
        backgroundColor: Colors.red.shade700,
        actions: [
          TextButton(
            onPressed: () {
              openSystemLocationSettings();
            },
            child: const Row(
              children: [
                Icon(Icons.settings, color: Colors.white, size: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
