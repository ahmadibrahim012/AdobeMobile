import 'package:flutter/material.dart';
import 'selected_prompt_demo.dart';

class PromptsPage extends StatefulWidget {
  const PromptsPage({super.key});

  @override
  State<PromptsPage> createState() => _PromptsPageState();
}

class _PromptsPageState extends State<PromptsPage>
    with TickerProviderStateMixin {
  final List<String> suggestions = const [
    "A girl from space and stars",
    "A man with cowboy hat in Canyon",
    "Psychedelic portrait",
    "Portrait of Beyoncé as doctor",
  ];

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();

  int? selectedIndex;
  bool _showLoading = false;
  bool _showSuccess = false;

  late AnimationController _loadingController;

  @override
  void initState() {
    super.initState();
    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  Future<void> _onGenerate() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Type or select a description first')),
      );
      return;
    }

    _focus.unfocus();
    setState(() {
      _showLoading = true;
      _showSuccess = false;
    });

    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    setState(() {
      _showLoading = false;
      _showSuccess = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    setState(() => _showSuccess = false);

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            SelectedPromptDemo(text: text, imagePath: 'assets/images/h1.jpg'),
      ),
    );
  }

  Future<void> _onRefreshToSelectedPrompt() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Select or type a description first')),
      );
      return;
    }
    _focus.unfocus();
    await Future.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SelectedPromptDemo(text: text, imagePath: ''),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F001F),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            RefreshIndicator(
              color: const Color(0xFFFF33CC),
              backgroundColor: const Color(0xFF1B0036),
              onRefresh: _onRefreshToSelectedPrompt,
              child: SingleChildScrollView(
                primary: true,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const Center(
                      child: Text(
                        'Promps',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Center(
                      child: Container(
                        width: double.infinity,
                        height: 130,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B0036),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.08),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: TextField(
                            controller: _controller,
                            focusNode: _focus,
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Type description here...",
                              hintStyle: TextStyle(color: Colors.white54),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: null,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    ...List.generate(suggestions.length, (index) {
                      final isSelected = selectedIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (selectedIndex == index) {
                              selectedIndex = null;
                            } else {
                              selectedIndex = index;
                              _controller.text = suggestions[index];
                              _controller
                                  .selection = TextSelection.fromPosition(
                                TextPosition(offset: _controller.text.length),
                              );
                              _focus.unfocus();
                            }
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF6C28FF),
                                      Color(0xFFFF33CC),
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  )
                                : null,
                            color: isSelected ? null : const Color(0xFF28143A),
                            borderRadius: BorderRadius.circular(500),
                          ),
                          child: Center(
                            child: Text(
                              suggestions[index],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 8),

                    GestureDetector(
                      onTap: _onGenerate,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C28FF), Color(0xFFFF33CC)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(500),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            "Generate",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            if (_showLoading)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ScaleTransition(
                    scale: Tween(begin: 0.8, end: 1.9).animate(
                      CurvedAnimation(
                        parent: _loadingController,
                        curve: Curves.easeInOut,
                      ),
                    ),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFF33CC),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ScaleTransition(
                    scale: Tween(begin: 1.0, end: 1.8).animate(
                      CurvedAnimation(
                        parent: _loadingController,
                        curve: Curves.easeInOut,
                      ),
                    ),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF6C28FF),
                      ),
                    ),
                  ),
                ],
              ),

            if (_showSuccess)
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7A5CFF), Color(0xFFFF4CC4)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(Icons.check, color: Colors.white, size: 48),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
