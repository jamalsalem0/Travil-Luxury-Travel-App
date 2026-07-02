import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui'; 
import 'package:cached_network_image/cached_network_image.dart';
import 'package:travil/features/discover/screens/details_screen.dart'; 
import '../../../models/destination_model.dart';
import '../widgets/destination_card.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  late PageController _pageController;
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.8);
    
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color darkBackground = Color(0xFF0F0F0F);
    const Color luxuryGold = Color(0xFFC8A96B);

    return Scaffold(
      backgroundColor: darkBackground,
      body: Stack( 
        children: [
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 25.0, sigmaY: 25.0), 
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut), 
                  child: child,
                );
              },
              child: CachedNetworkImage(
                key: ValueKey<int>(_currentPage.round()),
                imageUrl: mockDestinations[_currentPage.round()].imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                placeholder: (context, url) => Container(color: darkBackground),
                errorWidget: (context, url, error) => Container(
                  color: darkBackground,
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_not_supported_outlined, color: Colors.white24, size: 50),
                ),
              ),
            ),
          ),
          
          Container(color: darkBackground.withOpacity(0.6)),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Premium Custom AppBar ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, color: luxuryGold, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                'Mansoura, Egypt',
                                style: GoogleFonts.montserrat(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Hello, Jamal 👋',
                            style: GoogleFonts.montserrat(
                              color: Colors.white54,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.03),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withOpacity(0.05)),
                            ),
                            child: Stack(
                              children: [
                                const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 22),
                                Positioned(
                                  right: 2,
                                  top: 2,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: luxuryGold,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: luxuryGold.withOpacity(0.5), width: 1.5),
                            ),
                            child: const CircleAvatar(
                              radius: 18,
                              backgroundImage: CachedNetworkImageProvider(
                                'https://images.unsplash.com/photo-1578632767115-351597cf2477?q=80&w=400',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Discover',
                        style: GoogleFonts.montserrat(
                          fontSize: 16, 
                          fontWeight: FontWeight.w600,
                          color: luxuryGold, 
                          letterSpacing: 2.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'The World',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 42, 
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.1,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: mockDestinations.length,
                    itemBuilder: (context, index) {
                      double scale = 1.0;
                      if (_pageController.position.haveDimensions) {
                        scale = _pageController.page! - index;
                        scale = (1 - (scale.abs() * 0.15)).clamp(0.0, 1.0);
                      } else {
                        scale = index == 0 ? 1.0 : 0.85;
                      }

                      return Transform.scale(
                        scale: scale,
                        child: DestinationCard(
                          destination: mockDestinations[index],
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                transitionDuration: const Duration(milliseconds: 800),
                                reverseTransitionDuration: const Duration(milliseconds: 800),
                                pageBuilder: (context, animation, secondaryAnimation) {
                                  final curvedAnimation = CurvedAnimation(
                                    parent: animation,
                                    curve: Curves.easeInOutCubic,
                                  );
                                  return FadeTransition(
                                    opacity: curvedAnimation,
                                    child: DetailsScreen(destination: mockDestinations[index]), 
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}