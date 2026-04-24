import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../providers/auth_provider.dart';
import 'main_screen.dart';
import 'auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _bgController;

  late Animation<double> _logoFadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _nameFadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _taglineFadeAnimation;
  late Animation<double> _taglineSlideAnimation;

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );

    _bgController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    _logoFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.5, curve: Curves.elasticOut),
      ),
    );

    _nameFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.25, 0.55, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 20.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.3, 0.65, curve: Curves.easeOut),
      ),
    );

    _taglineFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.55, 0.95, curve: Curves.easeOut),
      ),
    );

    _taglineSlideAnimation = Tween<double>(begin: 12.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.55, 0.9, curve: Curves.easeOut),
      ),
    );

    _mainController.forward();
    _initializeApp();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  Future<void> _initializeApp() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    // Guarantee minimum 2.5s display (satisfies 2–3s requirement)
    final minDelay = Future.delayed(const Duration(milliseconds: 2500));

    // Wait for both providers to initialize (max 3s)
    int retries = 0;
    while ((!authProvider.isInitialized || !appProvider.isInitialized) &&
        retries < 30) {
      await Future.delayed(const Duration(milliseconds: 100));
      retries++;
    }

    // AppProvider._loadPreferences detects device language on first launch
    // and persists it — by here the locale is already applied to the app.

    await minDelay;

    if (!mounted) return;

    if (authProvider.isLoggedIn) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const MainScreen(),
          transitionDuration: const Duration(milliseconds: 500),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginScreen(),
          transitionDuration: const Duration(milliseconds: 500),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgController,
        builder: (context, _) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: const [
                  Color(0xFF0A0E1A),
                  Color(0xFF0D1B2A),
                  Color(0xFF0A1628),
                ],
                stops: [
                  0.0,
                  0.5 + 0.08 * math.sin(_bgController.value * 2 * math.pi),
                  1.0,
                ],
              ),
            ),
            child: Stack(
              children: [
                ..._buildBackgroundCircles(),
                Center(child: _buildContent()),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildBackgroundCircles() {
    return [
      Positioned(
        top: -120,
        right: -80,
        child: AnimatedBuilder(
          animation: _bgController,
          builder: (_, __) => Transform.rotate(
            angle: _bgController.value * 2 * math.pi,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF00D4FF).withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      Positioned(
        bottom: -160,
        left: -80,
        child: AnimatedBuilder(
          animation: _bgController,
          builder: (_, __) => Transform.rotate(
            angle: -_bgController.value * 2 * math.pi,
            child: Container(
              width: 380,
              height: 380,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF00D4FF).withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ];
  }

  Widget _buildContent() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (_, __) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo: elastic scale + fade
          Opacity(
            opacity: _logoFadeAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: _buildLogo(),
            ),
          ),
          const SizedBox(height: 40),
          // Brand name: slide up + fade
          Opacity(
            opacity: _nameFadeAnimation.value,
            child: Transform.translate(
              offset: Offset(0, _slideAnimation.value),
              child: _buildBrandName(),
            ),
          ),
          const SizedBox(height: 16),
          // Tagline: delayed fade + gentle slide
          Opacity(
            opacity: _taglineFadeAnimation.value,
            child: Transform.translate(
              offset: Offset(0, _taglineSlideAnimation.value),
              child: _buildTagline(),
            ),
          ),
          const SizedBox(height: 80),
          // Loading indicator
          Opacity(
            opacity: _nameFadeAnimation.value,
            child: _buildLoadingIndicator(),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D4FF).withValues(alpha: 0.30),
            blurRadius: 40,
            spreadRadius: 8,
          ),
          BoxShadow(
            color: const Color(0xFF00D4FF).withValues(alpha: 0.10),
            blurRadius: 80,
            spreadRadius: 20,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.asset(
          'assets/images/splash_logo.png',
          width: 120,
          height: 120,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildBrandName() {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Color(0xFFFFFFFF), Color(0xFFB8E8FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: const Text(
        'RENTO',
        style: TextStyle(
          color: Colors.white,
          fontSize: 44,
          fontWeight: FontWeight.w800,
          letterSpacing: 10,
        ),
      ),
    );
  }

  Widget _buildTagline() {
    return Text(
      'The Easiest Platform for Renting & Leasing',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: const Color(0xFF00D4FF).withValues(alpha: 0.85),
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        height: 1.5,
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 32,
      height: 32,
      child: CircularProgressIndicator(
        strokeWidth: 1.5,
        valueColor: AlwaysStoppedAnimation<Color>(
          const Color(0xFF00D4FF).withValues(alpha: 0.55),
        ),
      ),
    );
  }
}
