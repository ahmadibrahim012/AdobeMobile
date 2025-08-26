import 'package:flutter/material.dart';
import 'package:adobe/pages/home_elements/generated_preview_page.dart';

class ModelsPickerPage extends StatefulWidget {
  final String title;
  final String heroImage;
  final List<Map<String, String>> models;
  final List<Map<String, String>> zodiacItems;

  const ModelsPickerPage({
    super.key,
    required this.title,
    required this.heroImage,
    required this.models,
    required this.zodiacItems,
  });

  @override
  State<ModelsPickerPage> createState() => _ModelsPickerPageState();
}

class _ModelsPickerPageState extends State<ModelsPickerPage> {
  int? selectedModel;
  bool _isGenerating = false;

  Future<void> _handleGenerate() async {
    if (selectedModel == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a model first')),
      );
      return;
    }

    setState(() => _isGenerating = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    final chosen = widget.models[selectedModel!];
    final String image = chosen['image'] ?? '';
    final String modelTitle = (chosen['title']?.trim().isNotEmpty ?? false)
        ? chosen['title']!
        : 'Model';

    setState(() => _isGenerating = false);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GeneratedPreviewPage(
          zodiacTitle: widget.title,
          zodiacItems: widget.zodiacItems,
          modelTitle: modelTitle,
          modelImage: image,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F001F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F001F),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: AspectRatio(
                  aspectRatio: 3 / 4,
                  child: Image.asset(
                    widget.heroImage,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const ColoredBox(
                      color: Color(0xFF1E0F2E),
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),

              const Text(
                "Choose Your Model",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _CreateNewTile(onTap: () {}),
                    const SizedBox(width: 12),
                    ...List.generate(widget.models.length, (i) {
                      final m = widget.models[i];
                      final isSelected = selectedModel == i;
                      final img = m["image"] ?? '';
                      final title = m["title"] ?? 'Model';

                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: GestureDetector(
                          onTap: () => setState(() => selectedModel = i),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  gradient: isSelected
                                      ? const LinearGradient(
                                          colors: [
                                            Color(0xFF7A5CFF),
                                            Color(0xFFFF4CC4),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        )
                                      : null,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.asset(
                                    img,
                                    width: 72,
                                    height: 72,
                                    fit: BoxFit.cover,
                                    errorBuilder: (c, e, s) => const SizedBox(
                                      width: 72,
                                      height: 72,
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
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                width: 80,
                                child: Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Center(
                child: GestureDetector(
                  onTap: _isGenerating ? null : _handleGenerate,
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
                    child: _isGenerating
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            "Generate",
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

class _CreateNewTile extends StatelessWidget {
  final VoidCallback onTap;
  const _CreateNewTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF7A5CFF), Color(0xFFFF4CC4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 36),
          ),
        ),
        const SizedBox(height: 6),
        const SizedBox(
          width: 80,
          child: Text(
            "Create New",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
