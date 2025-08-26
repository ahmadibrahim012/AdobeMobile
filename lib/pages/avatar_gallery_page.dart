import 'package:flutter/material.dart';
import 'dart:math' as math;

class AvatarGalleryPage extends StatelessWidget {
  final String avatarName;
  final String avatarImage;
  final int gridCount;

  const AvatarGalleryPage({
    super.key,
    required this.avatarName,
    required this.avatarImage,
    this.gridCount = 12,
  });

  @override
  Widget build(BuildContext context) {
    final int thumbs = math.max(1, gridCount);

    return Scaffold(
      backgroundColor: const Color(0xFF0F001F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F001F),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          avatarName,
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
              ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: AspectRatio(
                  aspectRatio: 0.9,
                  child: Image.asset(
                    avatarImage,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const ColoredBox(
                      color: Color(0xFF25133A),
                      child: Center(
                        child: Icon(
                          Icons.person,
                          color: Colors.white54,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 50),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: thumbs,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.asset(
                      avatarImage,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => const ColoredBox(
                        color: Color(0xFF25133A),
                        child: Center(
                          child: Icon(Icons.person, color: Colors.white54),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              Center(
                child: _GradientSquareButton(
                  icon: Icons.delete_rounded,
                  onTap: () async {
                    final shouldDelete = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: const Color(0xFF1B0036),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: const Text(
                          'Delete avatar?',
                          style: TextStyle(color: Colors.white),
                        ),
                        content: const Text(
                          'This action cannot be undone.',
                          style: TextStyle(color: Colors.white70),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(false),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(true),
                            child: const Text(
                              'Delete',
                              style: TextStyle(color: Color(0xFFFF4CC4)),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientSquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GradientSquareButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6C2CF2), // purple
              Color(0xFFFF4CC4), // pink
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(Icons.delete_rounded, color: Colors.white, size: 30),
      ),
    );
  }
}
