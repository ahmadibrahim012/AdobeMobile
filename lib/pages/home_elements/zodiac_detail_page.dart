import 'package:flutter/material.dart';
import "package:adobe/pages/home_elements/models_picker_page.dart";

class ZodiacDetailPage extends StatelessWidget {
  final List<Map<String, String>> items;
  final int selectedIndex;
  final List<Map<String, String>> looksItems;

  const ZodiacDetailPage({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.looksItems,
  });

  @override
  Widget build(BuildContext context) {
    final selected = items[selectedIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF0F001F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F001F),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          selected['title'] ?? '',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Hero(
                tag: selected['image']!,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: AspectRatio(
                    aspectRatio: 3 / 4,
                    child: Image.asset(selected['image']!, fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                "In vestibulum posuere libero. Nulla quis tortor quis tortor "
                "pulvinar pretium. In hac habitasse platea dictumst. Donec "
                "porta placerat felis, volutpat ultricies sem volutpat sed.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, height: 1.4, fontSize: 19),
              ),
              const SizedBox(height: 25),

              LayoutBuilder(
                builder: (context, constraints) {
                  const int perRow = 4;
                  const double spacing = 12;
                  final double totalSpacing = spacing * (perRow - 1);
                  final double tileWidth =
                      (constraints.maxWidth - totalSpacing) / perRow;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: List.generate(items.length, (i) {
                      final it = items[i];
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => ZodiacDetailPage(
                                items: items,
                                selectedIndex: i,
                                looksItems: looksItems,
                              ),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          width: tileWidth,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: AspectRatio(
                                  aspectRatio: 1,
                                  child: Image.asset(
                                    it['image']!,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                it['title'] ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),

              const SizedBox(height: 28),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ModelsPickerPage(
                          title: selected['title'] ?? 'Choose',
                          heroImage: selected['image']!,
                          models: looksItems,
                          zodiacItems: items,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 54,
                    width: 220,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF7A5CFF), Color(0xFFFF4CC4)],
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Text(
                      "Continue",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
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
