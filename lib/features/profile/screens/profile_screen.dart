import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  // ==================== Colors ====================
  static const Color _bg = Color(0xFF080C16);
  static const Color _cardBg = Color(0xFF131A2A);
  static const Color _cardBg2 = Color(0xFF172035);
  static const Color _gold = Color(0xFFC8A96B);
  static const Color _softGold = Color(0xFFE7D3A7);
  static const Color _green = Color(0xFF39D98A);

  // ==================== Controllers ====================
  late final AnimationController _staggerController;
  late final AnimationController _loopController;
  late final AnimationController _countController;
  late final ScrollController _scrollController;

  // ==================== Staggered Animations ====================
  late final List<Animation<double>> _fadeAnims;
  late final List<Animation<Offset>> _slideAnims;
  late final Animation<double> _headerScale;
  late final Animation<double> _avatarScale;
  late final Animation<double> _avatarBorderRotation;

  // ==================== State ====================
  double _scrollOffset = 0;

  // عدد العناصر اللي هنعمل لها stagger animation
  static const int _staggerCount = 10;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    // Scroll Controller
    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          _scrollOffset = _scrollController.offset;
        });
      });

    // Stagger Controller
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    // Loop Controller - للأنيميشنات اللي بتفضل شغالة
    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    // Count-up Controller - للأرقام
    _countController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    // Header Scale
    _headerScale = Tween<double>(begin: 1.12, end: 1.0).animate(
      CurvedAnimation(
        parent: _staggerController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
      ),
    );

    // Avatar Scale
    _avatarScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _staggerController,
        curve: const Interval(0.10, 0.40, curve: Curves.elasticOut),
      ),
    );

    // Avatar Border Rotation
    _avatarBorderRotation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      _loopController,
    );

    // Staggered Fade & Slide Animations
    _fadeAnims = List.generate(_staggerCount, (i) {
      final start = (0.12 + i * 0.065).clamp(0.0, 0.85);
      final end = (start + 0.2).clamp(start + 0.05, 1.0);
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _slideAnims = List.generate(_staggerCount, (i) {
      final start = (0.12 + i * 0.065).clamp(0.0, 0.85);
      final end = (start + 0.2).clamp(start + 0.05, 1.0);
      return Tween<Offset>(
        begin: const Offset(0, 32),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );
    });

    // Start
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _staggerController.forward();
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) _countController.forward();
        });
      }
    });
  }

  @override
  void dispose() {
    _staggerController.dispose();
    _loopController.dispose();
    _countController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ==================== Helpers ====================
  Widget _staggeredWidget({
    required int index,
    required Widget child,
  }) {
    final idx = index.clamp(0, _staggerCount - 1);
    return AnimatedBuilder(
      animation: _staggerController,
      builder: (context, _) {
        return Opacity(
          opacity: _fadeAnims[idx].value,
          child: Transform.translate(
            offset: _slideAnims[idx].value,
            child: child,
          ),
        );
      },
    );
  }

  // ==================== Build ====================
  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          // Scrollable Content
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ========== Header ==========
              SliverToBoxAdapter(
                child: _buildHeader(topPadding, screenWidth),
              ),

              // ========== Content ==========
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 78),

                      // Name & Location & Badge
                      _staggeredWidget(
                        index: 1,
                        child: _buildUserInfo(),
                      ),

                      const SizedBox(height: 24),

                      // Profile Completion + Membership
                      _staggeredWidget(
                        index: 2,
                        child: _buildMembershipCard(),
                      ),

                      const SizedBox(height: 22),

                      // Stats
                      _staggeredWidget(
                        index: 3,
                        child: _buildAnimatedStats(),
                      ),

                      const SizedBox(height: 28),

                      // Recent Trips
                      _staggeredWidget(
                        index: 4,
                        child: _buildSectionHeader(
                          'Recent Trips',
                          'View All',
                        ),
                      ),

                      const SizedBox(height: 14),

                      _staggeredWidget(
                        index: 5,
                        child: _buildRecentTrips(),
                      ),

                      const SizedBox(height: 28),

                      // Quick Actions
                      _staggeredWidget(
                        index: 6,
                        child: _buildSectionHeader(
                          'Quick Actions',
                          null,
                        ),
                      ),

                      const SizedBox(height: 14),

                      _staggeredWidget(
                        index: 7,
                        child: _buildQuickActions(),
                      ),

                      const SizedBox(height: 28),

                      // Preferences
                      _staggeredWidget(
                        index: 8,
                        child: _buildSectionHeader(
                          'Preferences',
                          null,
                        ),
                      ),

                      const SizedBox(height: 12),

                      _staggeredWidget(
                        index: 8,
                        child: _buildPreferences(),
                      ),

                      const SizedBox(height: 24),

                      // Logout
                      _staggeredWidget(
                        index: 9,
                        child: _buildLogout(),
                      ),

                      const SizedBox(height: 32),

                      // App Version
                      _staggeredWidget(
                        index: 9,
                        child: Center(
                          child: Text(
                            'TRAVIL v1.0.0',
                            style: GoogleFonts.montserrat(
                              color: Colors.white24,
                              fontSize: 11,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ========== Floating App Bar ==========
          _buildFloatingAppBar(topPadding),
        ],
      ),
    );
  }

  // ==================== Header ====================
  Widget _buildHeader(double topPadding, double screenWidth) {
    final parallax = (_scrollOffset * 0.4).clamp(0.0, 80.0);
    final headerOpacity = (1 - _scrollOffset / 200).clamp(0.0, 1.0);

    return AnimatedBuilder(
      animation: _staggerController,
      builder: (context, child) {
        return Transform.scale(
          scale: _headerScale.value,
          alignment: Alignment.topCenter,
          child: child,
        );
      },
      child: SizedBox(
        height: 300,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Background Image with Parallax
            Positioned(
              top: -parallax,
              left: 0,
              right: 0,
              height: 300 + parallax,
              child: Opacity(
                opacity: headerOpacity,
                child: CachedNetworkImage(
                  imageUrl:
                      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1200',
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: _cardBg),
                  errorWidget: (_, __, ___) => Container(
                    color: _cardBg,
                    child: const Icon(
                      Icons.image_not_supported_rounded,
                      color: Colors.white24,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),

            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.20),
                      Colors.black.withOpacity(0.30),
                      _bg.withOpacity(0.85),
                      _bg,
                    ],
                    stops: const [0.0, 0.35, 0.75, 1.0],
                  ),
                ),
              ),
            ),

            // Avatar
            Positioned(
              bottom: -55,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedBuilder(
                  animation: _staggerController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _avatarScale.value,
                      child: child,
                    );
                  },
                  child: _buildAvatar(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== Avatar ====================
  Widget _buildAvatar() {
    return AnimatedBuilder(
      animation: _loopController,
      builder: (context, child) {
        return SizedBox(
          width: 136,
          height: 136,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Rotating Gold Border
              Transform.rotate(
                angle: _avatarBorderRotation.value,
                child: Container(
                  width: 136,
                  height: 136,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: [
                        _gold,
                        _gold.withOpacity(0.1),
                        _gold.withOpacity(0.05),
                        _gold.withOpacity(0.1),
                        _gold,
                      ],
                    ),
                  ),
                ),
              ),

              // Inner Avatar
              Container(
                width: 124,
                height: 124,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _bg,
                  border: Border.all(
                    color: _bg,
                    width: 4,
                  ),
                ),
                child: const CircleAvatar(
                  radius: 58,
                  backgroundColor: _cardBg,
                  backgroundImage: CachedNetworkImageProvider(
                    'https://images.unsplash.com/photo-1578632767115-351597cf2477?q=80&w=400',
                  ),
                ),
              ),

              // Online Status
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: _green,
                    shape: BoxShape.circle,
                    border: Border.all(color: _bg, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: _green.withOpacity(0.5),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),

              // Edit Button
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _gold,
                    shape: BoxShape.circle,
                    border: Border.all(color: _bg, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: _gold.withOpacity(0.4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: Colors.black,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==================== User Info ====================
  Widget _buildUserInfo() {
    return Center(
      child: Column(
        children: [
          Text(
            'Jamal Salem',
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on_outlined,
                color: _gold.withOpacity(0.8),
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                'Cairo, Egypt',
                style: GoogleFonts.montserrat(
                  color: Colors.white60,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Member since 2023',
                style: GoogleFonts.montserrat(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Badge
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _gold.withOpacity(0.18),
                  _gold.withOpacity(0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: _gold.withOpacity(0.35),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.workspace_premium_rounded,
                  color: _softGold,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  'PREMIUM MEMBER',
                  style: GoogleFonts.montserrat(
                    color: _softGold,
                    fontSize: 11,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== Membership Card ====================
  Widget _buildMembershipCard() {
    return AnimatedBuilder(
      animation: _loopController,
      builder: (context, child) {
        final shimmer = math.sin(_loopController.value * 2 * math.pi);

        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF1F1A0E),
                const Color(0xFF151B28),
                Color.lerp(
                  const Color(0xFF111722),
                  const Color(0xFF1A1510),
                  (shimmer + 1) / 2 * 0.3,
                )!,
              ],
            ),
            border: Border.all(
              color: _gold.withOpacity(0.22 + shimmer * 0.05),
            ),
            boxShadow: [
              BoxShadow(
                color: _gold.withOpacity(0.08),
                blurRadius: 30,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Profile Completion Ring
                  _buildCompletionRing(),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Traveler Club',
                          style: GoogleFonts.playfairDisplay(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Gold Tier · 2,450 Miles',
                          style: GoogleFonts.montserrat(
                            color: _softGold,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Arrow
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _gold.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_rounded,
                      color: _softGold,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Progress
              Text(
                '550 miles to Platinum',
                style: GoogleFonts.montserrat(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              Stack(
                children: [
                  // Background Bar
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  // Progress Bar مع Animation
                  AnimatedBuilder(
                    animation: _countController,
                    builder: (context, _) {
                      return FractionallySizedBox(
                        widthFactor: 0.82 * _countController.value,
                        child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFA07845),
                                _gold,
                                _softGold,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _gold.withOpacity(0.5),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ==================== Profile Completion Ring ====================
  Widget _buildCompletionRing() {
    return AnimatedBuilder(
      animation: _countController,
      builder: (context, _) {
        return SizedBox(
          width: 56,
          height: 56,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(56, 56),
                painter: CompletionRingPainter(
                  progress: 0.85 * _countController.value,
                  goldColor: _gold,
                ),
              ),
              Text(
                '${(85 * _countController.value).round()}%',
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==================== Animated Stats ====================
  Widget _buildAnimatedStats() {
    final stats = [
      _StatData(Icons.flight_takeoff_rounded, 'Trips', 12),
      _StatData(Icons.bookmark_border_rounded, 'Saved', 5),
      _StatData(Icons.star_border_rounded, 'Reviews', 8),
      _StatData(Icons.public_rounded, 'Countries', 6),
    ];

    return Row(
      children: stats.map((stat) {
        final index = stats.indexOf(stat);
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 5,
              right: index == stats.length - 1 ? 0 : 5,
            ),
            child: _buildSingleStatCard(stat),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSingleStatCard(_StatData stat) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Column(
        children: [
          Icon(stat.icon, color: _gold, size: 22),
          const SizedBox(height: 12),
          AnimatedBuilder(
            animation: _countController,
            builder: (context, _) {
              final value =
                  (stat.value * _countController.value).round();
              return Text(
                value.toString().padLeft(2, '0'),
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Text(
            stat.label,
            style: GoogleFonts.montserrat(
              color: Colors.white38,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== Section Header ====================
  Widget _buildSectionHeader(String title, String? action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: () {},
            child: Text(
              action,
              style: GoogleFonts.montserrat(
                color: _gold,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  // ==================== Recent Trips ====================
  Widget _buildRecentTrips() {
    final trips = [
      _TripData(
        'Paris, France',
        'Oct 15 - 22, 2024',
        'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?q=80&w=600',
        4.8,
      ),
      _TripData(
        'Bali, Indonesia',
        'Aug 03 - 10, 2024',
        'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=600',
        4.9,
      ),
      _TripData(
        'Dubai, UAE',
        'Jun 12 - 18, 2024',
        'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=600',
        4.7,
      ),
    ];

    return SizedBox(
      height: 195,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        clipBehavior: Clip.none,
        itemCount: trips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          return _buildTripCard(trips[index]);
        },
      ),
    );
  }

  Widget _buildTripCard(_TripData trip) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: _cardBg,
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            child: Stack(
              children: [
                SizedBox(
                  height: 115,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: trip.image,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: _cardBg2),
                    errorWidget: (_, __, ___) => Container(
                      color: _cardBg2,
                      child: const Icon(
                        Icons.image_outlined,
                        color: Colors.white24,
                      ),
                    ),
                  ),
                ),
                // Rating Badge
                Positioned(
                  top: 10,
                  right: 10,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: _gold,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              trip.rating.toString(),
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Info
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.title,
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      color: Colors.white38,
                      size: 13,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      trip.date,
                      style: GoogleFonts.montserrat(
                        color: Colors.white38,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== Quick Actions ====================
  Widget _buildQuickActions() {
    final actions = [
      _ActionData(
        Icons.person_outline_rounded,
        'Personal\nInfo',
        'Edit details',
      ),
      _ActionData(
        Icons.account_balance_wallet_outlined,
        'Payments',
        'Cards & billing',
      ),
      _ActionData(
        Icons.notifications_none_rounded,
        'Alerts',
        'Notifications',
      ),
      _ActionData(
        Icons.translate_rounded,
        'Language',
        'Preferences',
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.25,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        return _buildActionTile(actions[index]);
      },
    );
  }

  Widget _buildActionTile(_ActionData action) {
    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {},
          splashColor: _gold.withOpacity(0.08),
          highlightColor: _gold.withOpacity(0.04),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _gold.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _gold.withOpacity(0.12),
                    ),
                  ),
                  child: Icon(
                    action.icon,
                    color: _gold,
                    size: 24,
                  ),
                ),
                const Spacer(),
                Text(
                  action.title,
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  action.subtitle,
                  style: GoogleFonts.montserrat(
                    color: Colors.white38,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================== Preferences ====================
  Widget _buildPreferences() {
    final items = [
      _PrefData(
        Icons.shield_outlined,
        'Privacy & Security',
        'Password, 2FA, protection',
      ),
      _PrefData(
        Icons.support_agent_rounded,
        'Help Center',
        'Support, FAQ, contact',
      ),
      _PrefData(
        Icons.info_outline_rounded,
        'About Travil',
        'Terms, policies, version',
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final isLast = entry.key == items.length - 1;
          return Column(
            children: [
              _buildPrefTile(entry.value),
              if (!isLast)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Divider(
                    height: 1,
                    color: Colors.white.withOpacity(0.05),
                  ),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPrefTile(_PrefData pref) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(24),
        splashColor: _gold.withOpacity(0.06),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  pref.icon,
                  color: _gold,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pref.title,
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pref.subtitle,
                      style: GoogleFonts.montserrat(
                        color: Colors.white38,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white.withOpacity(0.2),
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== Logout ====================
  Widget _buildLogout() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _showLogoutDialog(),
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          decoration: BoxDecoration(
            color: Colors.redAccent.withOpacity(0.06),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.redAccent.withOpacity(0.15),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Colors.redAccent,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Log Out',
                      style: GoogleFonts.montserrat(
                        color: Colors.redAccent,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Sign out of your account',
                      style: GoogleFonts.montserrat(
                        color: Colors.redAccent.withOpacity(0.5),
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white.withOpacity(0.16),
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== Logout Dialog ====================
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: _cardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.10),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    color: Colors.redAccent,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Log Out?',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Are you sure you want to log out\nof your account?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    color: Colors.white54,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 26),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: Colors.white.withOpacity(0.12),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Log Out',
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==================== Floating App Bar ====================
  Widget _buildFloatingAppBar(double topPadding) {
    final showBar = _scrollOffset > 180;
    final barOpacity = showBar
        ? ((_scrollOffset - 180) / 60).clamp(0.0, 1.0)
        : 0.0;

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: IgnorePointer(
        ignoring: !showBar,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 220),
          opacity: barOpacity,
          child: ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: EdgeInsets.only(
                  top: topPadding + 8,
                  bottom: 12,
                  left: 20,
                  right: 20,
                ),
                decoration: BoxDecoration(
                  color: _bg.withOpacity(0.82),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: _cardBg,
                      backgroundImage: CachedNetworkImageProvider(
                        'https://images.unsplash.com/photo-1578632767115-351597cf2477?q=80&w=100',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Jamal Salem',
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    _buildTopBarIcon(Icons.notifications_none_rounded),
                    const SizedBox(width: 8),
                    _buildTopBarIcon(Icons.settings_outlined),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBarIcon(IconData icon) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white70, size: 20),
    );
  }
}

// ==================== Data Models ====================
class _StatData {
  final IconData icon;
  final String label;
  final int value;

  _StatData(this.icon, this.label, this.value);
}

class _TripData {
  final String title;
  final String date;
  final String image;
  final double rating;

  _TripData(this.title, this.date, this.image, this.rating);
}

class _ActionData {
  final IconData icon;
  final String title;
  final String subtitle;

  _ActionData(this.icon, this.title, this.subtitle);
}

class _PrefData {
  final IconData icon;
  final String title;
  final String subtitle;

  _PrefData(this.icon, this.title, this.subtitle);
}

// ==================== Completion Ring Painter ====================
class CompletionRingPainter extends CustomPainter {
  final double progress;
  final Color goldColor;

  CompletionRingPainter({
    required this.progress,
    required this.goldColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Background Ring
    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Progress Ring
    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
        colors: [
          goldColor.withOpacity(0.6),
          goldColor,
          const Color(0xFFE7D3A7),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CompletionRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}