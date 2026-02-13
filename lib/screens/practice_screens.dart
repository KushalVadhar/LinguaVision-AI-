import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  bool _isHardMode = false;
  int _currentIndex = 0;
  final int _totalCards = 12;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Review Deck',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        actions: [
          Row(
            children: [
              Text('Hard Mode',
                  style:
                      GoogleFonts.outfit(fontSize: 12, color: Colors.white60)),
              Switch(
                value: _isHardMode,
                onChanged: (val) => setState(() => _isHardMode = val),
                activeColor: const Color(0xFF6366F1),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / _totalCards,
              backgroundColor: Colors.white10,
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 8),
            Text('${_currentIndex + 1} of $_totalCards cards',
                style: GoogleFonts.outfit(color: Colors.white60)),
            const Spacer(),
            _buildFlashcard(),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(Icons.close, Colors.redAccent, "Forgot"),
                _buildActionButton(Icons.check, Colors.greenAccent, "Got it!"),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFlashcard() {
    return AspectRatio(
      aspectRatio: 0.7,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🍎', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 40),
            Text(
              'La Manzana',
              style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            const SizedBox(height: 12),
            if (!_isHardMode)
              Text(
                'Apple',
                style: GoogleFonts.outfit(fontSize: 18, color: Colors.white54),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.1),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Icon(icon, color: color, size: 32),
        ),
        const SizedBox(height: 8),
        Text(label,
            style:
                GoogleFonts.outfit(color: color, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class ConversationScreen extends StatelessWidget {
  const ConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sofia',
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Online • AI Tutor',
                style: GoogleFonts.outfit(
                    fontSize: 12, color: Colors.greenAccent)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _buildChatBubble(
                    "¡Hola! Welcome to the café. Would you like to order something in Spanish?",
                    false),
                _buildChatBubble(
                    "Hola Sofia! I would like one apple please.", true),
                _buildChatBubble(
                    "Great! Try saying: 'Quisiera una manzana, por favor.'",
                    false),
              ],
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isUser ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20).copyWith(
            bottomRight:
                isUser ? const Radius.circular(0) : const Radius.circular(20),
            bottomLeft:
                isUser ? const Radius.circular(20) : const Radius.circular(0),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.outfit(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Type your message...",
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.white30),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
                color: Color(0xFF6366F1), shape: BoxShape.circle),
            child: const Icon(Icons.mic, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
