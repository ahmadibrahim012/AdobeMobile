import 'package:flutter/material.dart';
import 'package:adobe/pages/home_elements/slider.dart';
import 'package:adobe/pages/home_elements/zodiac_carts.dart';
import 'package:adobe/pages/home_elements/looks.dart';
import 'package:adobe/pages/home_elements/glow_up.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          const UpgradeSlider(),
          const SizedBox(height: 10),
          ZodiacCards(),
          const SizedBox(height: 10),
          LooksCards(),
          const SizedBox(height: 10),
          glowUpCards(),
        ],
      ),
    );
  }
}
