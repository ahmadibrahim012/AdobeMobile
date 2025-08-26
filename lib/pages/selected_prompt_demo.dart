import 'dart:async';
import 'package:flutter/material.dart';

class SelectedPromptDemo extends StatelessWidget {
  final String text;
  final String imagePath;

  const SelectedPromptDemo({
    super.key,
    required this.text,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final imgWidth = width * 0.86;

    return Scaffold(
      backgroundColor: const Color(0xFF0F001F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F001F),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Promps', style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: _ImageSlideshow(
                  images: imagePath.trim().isEmpty
                      ? const []
                      : List.filled(3, imagePath),
                  borderRadius: 40,
                  aspectRatio: 1.0,
                  autoPlayInterval: const Duration(seconds: 3),
                ),
              ),

              const SizedBox(height: 18),

              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: imgWidth),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1B0036),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: const Color(0x14FFFFFF),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.35),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF16012B),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Text(
                          text,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                            height: 1.35,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 12,
                      bottom: -14,
                      child: _GradientSquareButton(
                        icon: Icons.edit_rounded,
                        size: 30,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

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

              const SizedBox(height: 42),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientSquareButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final VoidCallback onTap;

  const _GradientSquareButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF7A5CFF), Color(0xFFFF4CC4)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: size * 0.42),
      ),
    );
  }
}

class _ActionSquare extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionSquare({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('$label tapped')));
          },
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

class _ImageSlideshow extends StatefulWidget {
  final List<String> images;
  final double borderRadius;
  final double aspectRatio;
  final Duration autoPlayInterval;

  const _ImageSlideshow({
    required this.images,
    this.borderRadius = 40,
    this.aspectRatio = 1.0,
    this.autoPlayInterval = const Duration(seconds: 3),
  });

  @override
  State<_ImageSlideshow> createState() => _ImageSlideshowState();
}

class _ImageSlideshowState extends State<_ImageSlideshow> {
  late final PageController _controller;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    if (widget.images.length > 1) {
      _timer = Timer.periodic(widget.autoPlayInterval, (_) {
        if (!mounted) return;
        _index = (_index + 1) % widget.images.length;
        if (_controller.hasClients) {
          _controller.animateToPage(
            _index,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return _fallbackBox(widget.borderRadius, widget.aspectRatio);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: AspectRatio(
        aspectRatio: widget.aspectRatio,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: widget.images.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (context, i) {
                final img = widget.images[i];
                if (img.trim().isEmpty) {
                  return const ColoredBox(
                    color: Color(0xFF25133A),
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.white54,
                        size: 40,
                      ),
                    ),
                  );
                }
                return Image.asset(
                  img,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => const ColoredBox(
                    color: Color(0xFF25133A),
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.white54,
                        size: 40,
                      ),
                    ),
                  ),
                );
              },
            ),
            if (widget.images.length > 1)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(widget.images.length, (i) {
                    final isActive = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 10 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: isActive
                            ? Colors.white
                            : Colors.white.withOpacity(0.35),
                      ),
                    );
                  }),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _fallbackBox(double r, double aspect) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(r),
      child: AspectRatio(
        aspectRatio: aspect,
        child: const ColoredBox(
          color: Color(0xFF25133A),
          child: Center(
            child: Icon(
              Icons.image_not_supported,
              color: Colors.white54,
              size: 40,
            ),
          ),
        ),
      ),
    );
  }
}
