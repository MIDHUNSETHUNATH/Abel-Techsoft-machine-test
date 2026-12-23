
import 'dart:async';
import 'dart:math' as math;

import 'package:abel_techsoft/routes/app_routes.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {


  const SplashScreen({
    super.key,
    
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _entryController;
  late AnimationController _orbitController;

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: Curves.elasticOut,
      ),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeIn,
    );

    _entryController.forward();
    _orbitController.repeat();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

       Navigator.pushReplacementNamed(
    context,
    AppRoutes.home,
  );
    });
  }

  @override
  void dispose() {
    _entryController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.2),
            radius: 1.1,
            colors: [
              Color(0xFF101B45),
              Color(0xFF080D20),
              Color(0xFF02040B),
            ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background glowing lights
            Positioned(
              top: 100,
              left: -70,
              child: _glowCircle(
                const Color(0xFF087BFF),
                180,
              ),
            ),
            Positioned(
              bottom: 100,
              right: -70,
              child: _glowCircle(
                const Color(0xFFFF00B8),
                180,
              ),
            ),

            // Animated logo and company name
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 260,
                      height: 210,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Animated orbit
                          AnimatedBuilder(
                            animation: _orbitController,
                            builder: (context, child) {
                              return Transform.rotate(
                                angle: _orbitController.value *
                                    2 *
                                    math.pi,
                                child: CustomPaint(
                                  size: const Size(250, 150),
                                  painter: OrbitPainter(),
                                ),
                              );
                            },
                          ),

                          // Gradient A logo
                          ShaderMask(
                            shaderCallback: (bounds) {
                              return const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF00E5FF),
                                  Color(0xFF087BFF),
                                  Color(0xFF8B35FF),
                                  Color(0xFFFF20B8),
                                  Color(0xFFFFA500),
                                ],
                              ).createShader(bounds);
                            },
                            child: const Text(
                              'A',
                              style: TextStyle(
                                fontSize: 155,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                height: 1,
                                shadows: [
                                  Shadow(
                                    color: Color(0xFF008CFF),
                                    blurRadius: 35,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Company name
                    ShaderMask(
                      shaderCallback: (bounds) {
                        return const LinearGradient(
                          colors: [
                            Colors.white,
                            Color(0xFF00D9FF),
                            Color(0xFFB34DFF),
                            Color(0xFFFFA32A),
                          ],
                        ).createShader(bounds);
                      },
                      child: const Text(
                        'Abel Techsoft',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _dividerLine(),
                        const SizedBox(width: 12),
                        const Text(
                          'Pvt. Ltd.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 5,
                          ),
                        ),
                        const SizedBox(width: 12),
                        _dividerLine(),
                      ],
                    ),

                    const SizedBox(height: 35),

                    const Text(
                      'INNOVATION  •  TECHNOLOGY  •  EXCELLENCE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 9,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom loading indicator
            Positioned(
              bottom: 55,
              child: SizedBox(
                width: 100,
                child: LinearProgressIndicator(
                  minHeight: 3,
                  borderRadius: BorderRadius.circular(10),
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation(
                    Color(0xFF00CFFF),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glowCircle(Color color, double size) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.16),
              blurRadius: 100,
              spreadRadius: 30,
            ),
          ],
        ),
      ),
    );
  }

  Widget _dividerLine() {
    return Container(
      width: 35,
      height: 2,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF00D9FF),
            Color(0xFFFF28B8),
            Color(0xFFFFA32A),
          ],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

class OrbitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: size.width * 0.95,
      height: size.height * 0.35,
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF00E5FF),
          Color(0xFF087BFF),
          Color(0xFFB52CFF),
          Color(0xFFFF26B8),
          Color(0xFFFFA500),
        ],
      ).createShader(rect)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        3,
      );

    canvas.save();
    canvas.rotate(-0.22);
    canvas.drawOval(rect, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant OrbitPainter oldDelegate) => false;
}
