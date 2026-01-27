import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  WelcomeScreenState createState() => WelcomeScreenState();
}

class WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late AnimationController _gradientController;
  late Animation<Alignment> _topAlignmentAnimation;
  late Animation<Alignment> _bottomAlignmentAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOutCubic),
    );

    _topAlignmentAnimation = Tween<Alignment>(
      begin: Alignment.topLeft,
      end: Alignment.topRight,
    ).animate(CurvedAnimation(parent: _gradientController, curve: Curves.easeInOutSine));

    _bottomAlignmentAnimation = Tween<Alignment>(
      begin: Alignment.bottomRight,
      end: Alignment.bottomLeft,
    ).animate(CurvedAnimation(parent: _gradientController, curve: Curves.easeInOutSine));

    Timer(const Duration(milliseconds: 500), () => _animationController.forward());
  }

  @override
  void dispose() {
    _animationController.dispose();
    _gradientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _gradientController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: _topAlignmentAnimation.value,
                    end: _bottomAlignmentAnimation.value,
                    colors: [
                      Colors.deepPurple.shade800,
                      Colors.deepPurple.shade500,
                      Colors.purple.shade300,
                    ],
                  ),
                ),
              );
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(flex: 3),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                          Text(
                            'Vitamin+',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 64,
                              fontWeight: FontWeight.w900,
                              color: Colors.white, // Keeping white for readability on dark gradient
                              shadows: [
                                const Shadow(blurRadius: 20.0, color: Colors.black54, offset: Offset(2.0, 3.0)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Your daily dose of health, delivered.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.lato(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withAlpha(230),
                               shadows: [
                                const Shadow(blurRadius: 10.0, color: Colors.black45, offset: Offset(1.0, 1.0)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          FeatureIcon(icon: Icons.local_shipping_outlined, text: 'Fast Delivery'),
                          FeatureIcon(icon: Icons.health_and_safety_outlined, text: 'Premium Quality'),
                          FeatureIcon(icon: Icons.support_agent, text: 'AI Assistant'),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                           ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colorScheme.surface.withAlpha(204),
                              foregroundColor: colorScheme.primary,
                              minimumSize: const Size(double.infinity, 55),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                              elevation: 8,
                              shadowColor: Colors.black.withAlpha(76),
                            ),
                            onPressed: () => context.go('/register'),
                            child: Text('Get Started', style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 20),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: colorScheme.surface.withAlpha(204), width: 2),
                              foregroundColor: colorScheme.surface.withAlpha(204),
                              minimumSize: const Size(double.infinity, 55),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: () => context.go('/login'),
                            child: Text('I Already Have an Account', style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureIcon extends StatefulWidget {
  final IconData icon;
  final String text;

  const FeatureIcon({super.key, required this.icon, required this.text});

  @override
  State<FeatureIcon> createState() => FeatureIconState();
}

class FeatureIconState extends State<FeatureIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.2 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Column(
          children: [
            Icon(widget.icon, size: 40, color: Colors.white.withAlpha(230)),
            const SizedBox(height: 10),
            Text(
              widget.text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withAlpha(230),
                    fontWeight: FontWeight.w600,
                    shadows: [
                      const Shadow(blurRadius: 10.0, color: Colors.black45, offset: Offset(1.0, 1.0)),
                    ],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
