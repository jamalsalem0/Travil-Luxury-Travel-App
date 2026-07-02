import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../main_layout_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _mainController;
  late final AnimationController _loopController;

  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;

  late final Animation<double> _titleFade;
  late final Animation<double> _titleSlide;

  late final Animation<double> _dividerFade;
  late final Animation<double> _dividerScale;

  late final Animation<double> _subtitleFade;
  late final Animation<double> _subtitleSlide;

  late final Animation<double> _loadingFade;

  late final Animation<double> _planeProgress;
  late final Animation<double> _planeScale;
  late final Animation<double> _planeOpacity;
  late final Animation<double> _planeRotation;

  static const Color _bg = Color(0xFF070B14);
  static const Color _bg2 = Color(0xFF101827);
  static const Color _gold = Color(0xFFC8A96B);
  static const Color _softGold = Color(0xFFE7D3A7);

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    );

    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _logoFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.00, 0.28, curve: Curves.easeOut),
      ),
    );

    _logoScale = Tween<double>(begin: 0.72, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.00, 0.34, curve: Curves.easeOutBack),
      ),
    );

    _titleFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.12, 0.40, curve: Curves.easeOut),
      ),
    );

    _titleSlide = Tween<double>(begin: 24, end: 0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.12, 0.40, curve: Curves.easeOutCubic),
      ),
    );

    _dividerFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.28, 0.48, curve: Curves.easeIn),
      ),
    );

    _dividerScale = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.28, 0.52, curve: Curves.easeOutCubic),
      ),
    );

    _subtitleFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.34, 0.60, curve: Curves.easeOut),
      ),
    );

    _subtitleSlide = Tween<double>(begin: 18, end: 0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.34, 0.60, curve: Curves.easeOutCubic),
      ),
    );

    _loadingFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.58, 0.82, curve: Curves.easeIn),
      ),
    );

    _planeProgress = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.16, 0.92, curve: Curves.easeInOutCubic),
    );

    _planeScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.55, end: 1.22),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.22, end: 0.82),
        weight: 55,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.16, 0.92),
      ),
    );

    _planeOpacity = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 1),
        weight: 12,
      ),
      TweenSequenceItem(
        tween: ConstantTween<double>(1),
        weight: 70,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1, end: 0),
        weight: 18,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.16, 0.92),
      ),
    );

    _planeRotation = Tween<double>(begin: -0.45, end: -0.10).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.16, 0.92, curve: Curves.easeInOut),
      ),
    );

    _start();
  }

  Future<void> _start() async {
    await _mainController.forward();

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 900),
        pageBuilder: (_, __, ___) => const MainLayoutScreen(),
        transitionsBuilder: (_, animation, __, child) {
          final fade = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );

          final scale = Tween<double>(begin: 1.03, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOut),
          );

          return FadeTransition(
            opacity: fade,
            child: ScaleTransition(
              scale: scale,
              child: child,
            ),
          );
        },
      ),
    );
  }

  Offset _getBezierPoint(
    Offset start,
    Offset control,
    Offset end,
    double t,
  ) {
    final double x = math.pow(1 - t, 2) * start.dx +
        2 * (1 - t) * t * control.dx +
        math.pow(t, 2) * end.dx;

    final double y = math.pow(1 - t, 2) * start.dy +
        2 * (1 - t) * t * control.dy +
        math.pow(t, 2) * end.dy;

    return Offset(x.toDouble(), y.toDouble());
  }

  @override
  void dispose() {
    _mainController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double loop = _loopController.value;

    final Offset start = Offset(-50, size.height * 0.78);
    final Offset control = Offset(size.width * 0.44, size.height * 0.58);
    final Offset end = Offset(size.width + 50, size.height * 0.20);

    final Offset planePosition = _getBezierPoint(
      start,
      control,
      end,
      _planeProgress.value,
    );

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          _buildBackground(loop),

          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _mainController,
                builder: (context, _) {
                  return CustomPaint(
                    painter: FlightTrailPainter(
                      progress: _planeProgress.value,
                      color: _gold.withOpacity(0.45),
                    ),
                  );
                },
              ),
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildLogoBadge(loop),
                const SizedBox(height: 28),
                _buildTitle(),
                const SizedBox(height: 18),
                _buildDivider(),
                const SizedBox(height: 18),
                _buildSubtitle(),
              ],
            ),
          ),

          Positioned(
            left: planePosition.dx - 26,
            top: planePosition.dy - 26,
            child: AnimatedBuilder(
              animation: _mainController,
              builder: (context, child) {
                return Opacity(
                  opacity: _planeOpacity.value,
                  child: Transform.scale(
                    scale: _planeScale.value,
                    child: Transform.rotate(
                      angle: _planeRotation.value,
                      child: child,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: _gold.withOpacity(0.55),
                      blurRadius: 26,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.flight_rounded,
                  color: _gold,
                  size: 42,
                ),
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 42,
            child: SafeArea(
              top: false,
              child: _buildLoading(loop),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground(double loop) {
    final double offset1 = math.sin(loop * 2 * math.pi) * 18;
    final double offset2 = math.cos(loop * 2 * math.pi) * 15;

    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _bg2,
                _bg,
                Color(0xFF05070C),
              ],
            ),
          ),
        ),

        Align(
          alignment: Alignment.topRight,
          child: Transform.translate(
            offset: Offset(-20 + offset1, 10 + offset2),
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _gold.withOpacity(0.10),
                    blurRadius: 120,
                    spreadRadius: 25,
                  ),
                ],
              ),
            ),
          ),
        ),

        Align(
          alignment: Alignment.bottomLeft,
          child: Transform.translate(
            offset: Offset(10 - offset2, -20 - offset1),
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _gold.withOpacity(0.07),
                    blurRadius: 100,
                    spreadRadius: 20,
                  ),
                ],
              ),
            ),
          ),
        ),

        Center(
          child: Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  _gold.withOpacity(0.08),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLogoBadge(double loop) {
    final double pulse = 1 + (math.sin(loop * 2 * math.pi) * 0.03);

    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, _) {
        return Opacity(
          opacity: _logoFade.value,
          child: Transform.scale(
            scale: _logoScale.value,
            child: Transform.scale(
              scale: pulse,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 106,
                    height: 106,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _gold.withOpacity(0.16),
                        width: 1,
                      ),
                    ),
                  ),
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF1B1E28),
                          const Color(0xFF11151D),
                          _bg,
                        ],
                      ),
                      border: Border.all(
                        color: _gold.withOpacity(0.55),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _gold.withOpacity(0.22),
                          blurRadius: 24,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.explore_rounded,
                      color: _softGold,
                      size: 36,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, child) {
        return Opacity(
          opacity: _titleFade.value,
          child: Transform.translate(
            offset: Offset(0, _titleSlide.value),
            child: child,
          ),
        );
      },
      child: ShaderMask(
        shaderCallback: (bounds) {
          return const LinearGradient(
            colors: [
              _softGold,
              Colors.white,
              _gold,
            ],
          ).createShader(bounds);
        },
        child: Text(
          'T R A V I L',
          style: GoogleFonts.cinzel(
            color: Colors.white,
            fontSize: 38,
            fontWeight: FontWeight.w700,
            letterSpacing: 8,
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, _) {
        return Opacity(
          opacity: _dividerFade.value,
          child: Transform.scale(
            scaleX: _dividerScale.value,
            child: SizedBox(
              width: 200,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            _gold.withOpacity(0.9),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _gold,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _gold.withOpacity(0.7),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _gold.withOpacity(0.9),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSubtitle() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, child) {
        return Opacity(
          opacity: _subtitleFade.value,
          child: Transform.translate(
            offset: Offset(0, _subtitleSlide.value),
            child: child,
          ),
        );
      },
      child: Text(
        'LUXURY TRAVEL EXPERIENCES',
        textAlign: TextAlign.center,
        style: GoogleFonts.montserrat(
          color: _gold.withOpacity(0.88),
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: 4.2,
        ),
      ),
    );
  }

  Widget _buildLoading(double loop) {
    double dotOpacity(int index) {
      final value = math.sin((loop * 2 * math.pi) - (index * 0.7));
      return 0.25 + ((value + 1) / 2) * 0.75;
    }

    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, _) {
        return Opacity(
          opacity: _loadingFade.value,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Preparing your next journey...',
                style: GoogleFonts.montserrat(
                  color: Colors.white.withOpacity(0.55),
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: _gold.withOpacity(dotOpacity(index)),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _gold.withOpacity(0.35),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class FlightTrailPainter extends CustomPainter {
  final double progress;
  final Color color;

  FlightTrailPainter({
    required this.progress,
    required this.color,
  });

  Offset _getBezierPoint(
    Offset start,
    Offset control,
    Offset end,
    double t,
  ) {
    final double x = math.pow(1 - t, 2) * start.dx +
        2 * (1 - t) * t * control.dx +
        math.pow(t, 2) * end.dx;

    final double y = math.pow(1 - t, 2) * start.dy +
        2 * (1 - t) * t * control.dy +
        math.pow(t, 2) * end.dy;

    return Offset(x.toDouble(), y.toDouble());
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0.01) return;

    final Offset start = Offset(-50, size.height * 0.78);
    final Offset control = Offset(size.width * 0.44, size.height * 0.58);
    final Offset end = Offset(size.width + 50, size.height * 0.20);

    final double tailStart = (progress - 0.24).clamp(0.0, 1.0);

    final Path path = Path();
    bool started = false;

    for (double t = tailStart; t <= progress; t += 0.015) {
      final point = _getBezierPoint(start, control, end, t);
      if (!started) {
        path.moveTo(point.dx, point.dy);
        started = true;
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    final Offset from = _getBezierPoint(start, control, end, tailStart);
    final Offset to = _getBezierPoint(start, control, end, progress);

    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..shader = LinearGradient(
        colors: [
          color.withOpacity(0.0),
          color,
        ],
      ).createShader(Rect.fromPoints(from, to));

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant FlightTrailPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}