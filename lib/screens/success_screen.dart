import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';
import 'welcome_screen.dart';

class SuccessScreen extends StatefulWidget {
  final String userName;

  const SuccessScreen({super.key, required this.userName});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Confetti setup
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 4),
    );

    // Scale animation for the checkmark
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    // Start both on load
    _confettiController.play();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // Confetti widget positioned at top center
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2, // downward
              emissionFrequency: 0.06,
              numberOfParticles: 20,
              gravity: 0.2,
              colors: const [
                Color(0xFFE94560),
                Color(0xFF0F3460),
                Colors.white,
                Color(0xFFFFD700),
                Color(0xFF00E5FF),
              ],
            ),

            // Main content
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Animated checkmark icon
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: const Color(0xFF16213E),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF00E676),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00E676).withOpacity(0.3),
                              blurRadius: 24,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          size: 60,
                          color: Color(0xFF00E676),
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // "You're in!" heading
                    const Text(
                      'You\'re in! 🎉',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.0,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Personalized message with user's name
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFFB0B0C3),
                          height: 1.5,
                        ),
                        children: [
                          const TextSpan(text: 'Welcome aboard, '),
                          TextSpan(
                            text: widget.userName,
                            style: const TextStyle(
                              color: Color(0xFFE94560),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const TextSpan(
                            text:
                                '!\nYour account has been successfully created.',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Subtitle
                    const Text(
                      'Thank you for joining the adventure.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Color(0xFF6B6B80)),
                    ),

                    const SizedBox(height: 50),

                    // Replay confetti button
                    TextButton.icon(
                      onPressed: () => _confettiController.play(),
                      icon: const Icon(
                        Icons.celebration_outlined,
                        color: Color(0xFFE94560),
                      ),
                      label: const Text(
                        'Celebrate again!',
                        style: TextStyle(color: Color(0xFFE94560)),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Go back to start (navigates to welcome, removes back stack)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _goHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE94560),
                          foregroundColor: Colors.white,
                          elevation: 6,
                          shadowColor: const Color(0xFFE94560).withOpacity(0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Back to Start',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
