
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  Timer? splashTimer;

  late AnimationController introController;
  late AnimationController loadingController;

  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;
  late Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );

    // Intro animation
    introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    fadeAnimation = CurvedAnimation(
      parent: introController,
      curve: Curves.easeIn,
    );

    scaleAnimation = Tween<double>(
      begin: 0.90,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: introController,
        curve: Curves.easeOutCubic,
      ),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: introController,
        curve: Curves.easeOutCubic,
      ),
    );

    // Loading animation
    loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();

    introController.forward();

    // Navigate to home
    splashTimer = Timer(
      const Duration(seconds: 3),
      () {
        if (!mounted) return;

        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (
              context,
              animation,
              secondaryAnimation,
            ) => const HomeScreen(),

            transitionsBuilder: (
              context,
              animation,
              secondaryAnimation,
              child,
            ) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },

            transitionDuration: const Duration(
              milliseconds: 800,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    splashTimer?.cancel();

    introController.dispose();
    loadingController.dispose();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF032015),

      body: SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          children: [

            // Forest background artwork
            Image.asset(
              'assets/images/grawwake_splash_bg.webp',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),

            // Dark overlay for text readability
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x2200150C),
                    Color(0x0000150C),
                    Color(0x3300150C),
                    Color(0x9900150C),
                  ],
                  stops: [
                    0.0,
                    0.40,
                    0.70,
                    1.0,
                  ],
                ),
              ),
            ),

            // Brand section
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {

                  return Stack(
                    children: [

                      Positioned(
                        left: 0,
                        right: 0,
                        top: constraints.maxHeight * 0.59,

                        child: FadeTransition(
                          opacity: fadeAnimation,

                          child: SlideTransition(
                            position: slideAnimation,

                            child: ScaleTransition(
                              scale: scaleAnimation,

                              child: Column(
                                children: [

                                  // App name
                                  const Text(
                                    'GrowWake',

                                    style: TextStyle(
                                      fontSize: 36,
                                      fontWeight:
                                          FontWeight.w700,
                                      letterSpacing: -1.2,
                                      color: Colors.white,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black54,
                                          blurRadius: 15,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // Tagline
                                  const Text(
                                    'Wake up. Grow better.',

                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight:
                                          FontWeight.w500,
                                      letterSpacing: 0.3,
                                      color: Color(0xFFE2F5D9),
                                      shadows: [
                                        Shadow(
                                          color: Colors.black54,
                                          blurRadius: 10,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Bottom loading indicator
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 24,

                        child: FadeTransition(
                          opacity: fadeAnimation,

                          child: Center(
                            child: AnimatedBuilder(
                              animation: loadingController,

                              builder: (context, child) {

                                return Container(
                                  width: 76,
                                  height: 5,

                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF52734D,
                                    ).withOpacity(0.65),

                                    borderRadius:
                                        BorderRadius.circular(20),
                                  ),

                                  child: Align(
                                    alignment: Alignment(
                                      (loadingController.value *
                                          2) - 1,
                                      0,
                                    ),

                                    child: Container(
                                      width: 34,
                                      height: 5,

                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFFC4F36B,
                                        ),

                                        borderRadius:
                                            BorderRadius.circular(20),

                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(
                                              0xFFC4F36B,
                                            ).withOpacity(0.5),
                                            blurRadius: 10,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
