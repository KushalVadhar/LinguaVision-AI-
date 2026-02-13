import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'setup_complete_screen.dart';

class CommitmentSelectionScreen extends StatefulWidget {
  final String targetLanguage;

  const CommitmentSelectionScreen({
    super.key,
    required this.targetLanguage,
  });

  @override
  State<CommitmentSelectionScreen> createState() =>
      _CommitmentSelectionScreenState();
}

class _CommitmentSelectionScreenState extends State<CommitmentSelectionScreen> {
  int _selectedMinutes = 10;
  String _selectedReminder = 'Evening';

  final Map<int, String> _feedbackMap = {
    5: 'Five minutes is all it takes to keep your streak alive! Small, consistent steps lead to big victories over time. Keep that momentum going!',
    10: 'Ten minutes a day is a fantastic commitment for steady progress. This rhythm ensures the language stays fresh in your mind. Great choice!',
    15: 'Choosing fifteen minutes shows you\'re serious about building a solid foundation. You\'ll notice your confidence growing week by week.',
    20: 'Twenty minutes a day is a strong improvement pace that will rapidly expand your vocabulary. Your fluency will soar before you know it.',
    30: 'Wow, thirty minutes! You\'re on the fast track to mastery. Prepare to be amazed at how quickly the world starts speaking back to you!',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/onboarding_bg.png',
              fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.6),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Your Daily Pace',
                    style: GoogleFonts.outfit(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'How much time can you spare today? Even five minutes a day builds a powerful habit.',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Time Selection Cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [5, 10, 15, 20, 30].map((mins) {
                      final isSelected = _selectedMinutes == mins;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedMinutes = mins),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: (MediaQuery.of(context).size.width - 80) / 5,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF6366F1)
                                : Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.2),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '$mins',
                                style: GoogleFonts.outfit(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'min',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 32),

                  // Dynamic Feedback Card
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(24),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            const Text('🎯', style: TextStyle(fontSize: 32)),
                            const SizedBox(height: 16),
                            Text(
                              _feedbackMap[_selectedMinutes]!,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                height: 1.5,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 48),

                  Text(
                    'Learning Reminders',
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'When should we send a gentle nudge to keep your streak alive?',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Reminder Choice Chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        ['Morning', 'Afternoon', 'Evening', 'None'].map((time) {
                      final isSelected = _selectedReminder == time;
                      return ChoiceChip(
                        label: Text(time),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected)
                            setState(() => _selectedReminder = time);
                        },
                        selectedColor: const Color(0xFF6366F1),
                        backgroundColor: Colors.white.withOpacity(0.1),
                        labelStyle: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      );
                    }).toList(),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SetupCompleteScreen(
                              targetLanguage: widget.targetLanguage,
                              level:
                                  'Beginner', // In a real app, this would be passed through
                              minutes: _selectedMinutes,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Start My Journey',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
