import 'package:flutter/material.dart';

class SettingsDrawer extends StatelessWidget {
  const SettingsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF14002D),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          children: [
            _drawerButton(Icons.star, 'Try Premium'),
            _drawerButton(Icons.restore, 'Restore Purchase'),
            _drawerButton(Icons.shield, 'Privacy Policy'),
            _drawerButton(Icons.edit_note, 'Terms of Use'),
            _drawerButton(Icons.star_rate, 'Rate Us'),
            _drawerButton(Icons.home, 'Homepage'),
            _drawerButton(Icons.smart_toy, 'Get AI Chatbot'),
            _drawerButton(Icons.record_voice_over, 'Get Voice Changer'),
          ],
        ),
      ),
    );
  }

  Widget _drawerButton(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFFB84DFF), Color(0xFF9333EA)],
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(label, style: const TextStyle(color: Colors.white)),
        onTap: () {},
      ),
    );
  }
}
