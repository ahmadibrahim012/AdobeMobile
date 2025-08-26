import 'package:flutter/material.dart';
import "package:adobe/pages/home_elements/zodiac_detail_page.dart";
import "package:adobe/pages/home_elements/models_picker_page.dart";

class ZodiacCards extends StatelessWidget {
  ZodiacCards({super.key});

  final List<Map<String, String>> zodiacItems = const [
    {"image": "assets/images/icon1.jpg", "title": "Zodiac Air"},
    {"image": "assets/images/icon2.avif", "title": "Zodiac Fire"},
    {"image": "assets/images/icon3.webp", "title": "Zodiac Earth"},
    {"image": "assets/images/icon4.jpg", "title": "Zodiac Water"},
  ];

  final List<Map<String, String>> looksItems = const [
    {"image": "assets/images/h1.jpg", "title": "Professional Shooting"},
    {"image": "assets/images/h2.jpg", "title": "Force Edits"},
    {"image": "assets/images/h3.jpg", "title": "Hairstyles Feminim"},
    {"image": "assets/images/h4.jpg", "title": "Hairstyle Masculine"},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Zodiac',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: zodiacItems.length,
            itemBuilder: (context, index) {
              final item = zodiacItems[index];
              return Container(
                margin: const EdgeInsets.only(right: 12),
                width: 100,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ZodiacDetailPage(
                          items: zodiacItems,
                          selectedIndex: index,
                          looksItems: looksItems,
                        ),
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Hero(
                        tag: item['image']!,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            item['image']!,
                            height: 90,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
