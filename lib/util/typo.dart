import 'package:flutter/material.dart';

const TextStyle hintStyle = TextStyle(
    fontSize: 16,
    fontVariations: <FontVariation>[
      FontVariation('wght', 520.0),
    ],
    color: Color.fromRGBO(170, 170, 170, 1));

class Primary {
  static const TextStyle titleLarge = TextStyle(
    fontSize: 16,
    color: Colors.black,
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 550)],
    letterSpacing: -0.5,
  );
  static const TextStyle title = TextStyle(
    fontSize: 15,
    color: Colors.black,
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 600)],
    letterSpacing: -0.5,
  );
  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    color: Colors.black,
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 550)],
    letterSpacing: -0.5,
  );
}

class Secondary {
  static const TextStyle heading = TextStyle(
    fontSize: 20,
    color: Color(0xFF777777),
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 400)],
    // letterSpacing: -0.5,
  );
  static const TextStyle title = TextStyle(
    fontSize: 14,
    color: Color(0xFF777777),
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 400)],
    // letterSpacing: -0.5,
  );
  static const TextStyle titleSmall = TextStyle(
    fontSize: 13.8,
    color: Color(0xFF777777),
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 400)],
    letterSpacing: -0.2,
  );
}

class Bold {
  static const TextStyle heading = TextStyle(
    fontSize: 20,
    color: Colors.black,
    fontFamily: 'Open',
    fontVariations: [FontVariation('wght', 600)],
    letterSpacing: 0.1,
  );
  static const TextStyle headingLarge = TextStyle(fontSize: 22, fontWeight: FontWeight.w700, fontVariations: [FontVariation('wght', 700)], color: Colors.black);
}
