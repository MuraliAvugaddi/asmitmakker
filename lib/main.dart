import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'home_page.dart';
import 'theme.dart';

void main() {
  // Faster scroll-reveal response than the default 500 ms.
  VisibilityDetectorController.instance.updateInterval =
      const Duration(milliseconds: 80);
  runApp(const AsmitMakkarApp());
}

class AsmitMakkarApp extends StatelessWidget {
  const AsmitMakkarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Asmit Makkar · Jewels Speak — Bespoke Bridal & Heirloom Jewellery',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const HomePage(),
    );
  }
}
