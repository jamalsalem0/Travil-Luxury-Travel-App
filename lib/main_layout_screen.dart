import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travil/features/booking/providers/nav_provider.dart';
import 'core/widgets/custom_bottom_nav.dart';
import 'features/discover/screens/discover_screen.dart';
import 'features/tickets/screens/saved_tickets_screen.dart'; 
import 'features/profile/screens/profile_screen.dart';    

class MainLayoutScreen extends ConsumerWidget {
  const MainLayoutScreen({super.key});

  final List<Widget> _screens = const [
    DiscoverScreen(),
    SavedTicketsScreen(), 
    ProfileScreen(),      
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavIndexProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      extendBody: true, 
      body: IndexedStack(
        index: currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: const CustomBottomNavigationBar(),
    );
  }
}