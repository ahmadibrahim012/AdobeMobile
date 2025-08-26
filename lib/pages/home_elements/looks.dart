import 'package:flutter/material.dart';

class LooksCards extends StatelessWidget {
  final List<Map<String, String>> looksItems = [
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
            'Looks',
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
            itemCount: looksItems.length,
            itemBuilder: (context, index) {
              final item = looksItems[index];
              return Container(
                margin: const EdgeInsets.only(right: 12),
                width: 100,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        item['image']!,
                        height: 90,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item['title']!,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
