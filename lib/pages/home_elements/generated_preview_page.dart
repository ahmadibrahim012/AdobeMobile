import 'package:flutter/material.dart';
import 'dart:math' as math;

class GeneratedPreviewPage extends StatelessWidget {
  final String zodiacTitle;
  final List<Map<String, String>> zodiacItems;
  final String modelTitle;
  final String modelImage;

  const GeneratedPreviewPage({
    super.key,
    required this.zodiacTitle,
    required this.zodiacItems,
    required this.modelTitle,
    required this.modelImage,
  });

  @override
  Widget build(BuildContext context) {
    final gridCount = math.min(zodiacItems.length, 6);

    return Scaffold(
      backgroundColor: const Color(0xFF0F001F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F001F),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          zodiacTitle,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: gridCount,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, i) {
                  final it = zodiacItems[i];
                  final img = it['image'] ?? '';

                  return ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: img.trim().isEmpty
                          ? const ColoredBox(
                              color: Color(0xFF25133A),
                              child: Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  color: Colors.white54,
                                ),
                              ),
                            )
                          : Image.asset(
                              img,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) => const ColoredBox(
                                color: Color(0xFF25133A),
                                child: Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    color: Colors.white54,
                                  ),
                                ),
                              ),
                            ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF25133A),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: modelImage.trim().isEmpty
                          ? const SizedBox(
                              width: 48,
                              height: 48,
                              child: ColoredBox(
                                color: Color(0xFF1E0F2E),
                                child: Icon(
                                  Icons.person,
                                  color: Colors.white54,
                                ),
                              ),
                            )
                          : Image.asset(
                              modelImage,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) => const SizedBox(
                                width: 50,
                                height: 50,
                                child: ColoredBox(
                                  color: Color(0xFF1E0F2E),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.white54,
                                  ),
                                ),
                              ),
                            ),
                    ),
                    const SizedBox(width: 25),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            modelTitle,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _ActionSquare(icon: Icons.ios_share_rounded, label: 'Share'),
                  _ActionSquare(
                    icon: Icons.download_rounded,
                    label: 'Download',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionSquare extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionSquare({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$label tapped'))),
          child: Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF7A5CFF), Color(0xFFFF4CC4)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
