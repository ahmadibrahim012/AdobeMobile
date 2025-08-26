import 'package:flutter/material.dart';

class glowUpCards extends StatelessWidget {
  final List<Map<String, String>> glowUpItems = [
    {"image": "assets/images/en1.png", "title": "Cinematic"},
    {"image": "assets/images/en2.png", "title": "Force Edits"},
    {"image": "assets/images/en3.jpg", "title": "Science Fiction"},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Glow Up',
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
            itemCount: glowUpItems.length,
            itemBuilder: (context, index) {
              final item = glowUpItems[index];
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
