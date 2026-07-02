import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/destination_model.dart';
import '../../tickets/screens/ticket_screen.dart';
import '../providers/seat_provider.dart';

class SeatSelectionScreen extends ConsumerWidget {
  final Destination destination;

  const SeatSelectionScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const Color darkBackground = Color(0xFF0F0F0F);
    const Color luxuryGold = Color(0xFFC8A96B);
    
    final selectedSeat = ref.watch(seatSelectionProvider);
    final bookedSeats = ref.watch(bookedSeatsProvider);

    return Scaffold(
      backgroundColor: darkBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Select Seat',
          style: GoogleFonts.playfairDisplay(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem('Available', Colors.white.withOpacity(0.1)),
                const SizedBox(width: 20),
                _buildLegendItem('Booked', Colors.white.withOpacity(0.02), isBooked: true),
                const SizedBox(width: 20),
                _buildLegendItem('Selected', luxuryGold),
              ],
            ),
          ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.03),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(100), 
                  topRight: Radius.circular(100),
                ),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: 10, 
                itemBuilder: (context, rowIndex) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSeat(context, ref, '${rowIndex + 1}A', selectedSeat, bookedSeats, luxuryGold),
                        _buildSeat(context, ref, '${rowIndex + 1}B', selectedSeat, bookedSeats, luxuryGold),
                        
                        SizedBox(
                          width: 30,
                          child: Center(
                            child: Text(
                              '${rowIndex + 1}',
                              style: GoogleFonts.montserrat(color: Colors.white54, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        
                        _buildSeat(context, ref, '${rowIndex + 1}C', selectedSeat, bookedSeats, luxuryGold),
                        _buildSeat(context, ref, '${rowIndex + 1}D', selectedSeat, bookedSeats, luxuryGold),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              color: darkBackground,
              border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
            ),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Selected Seat', style: GoogleFonts.montserrat(color: Colors.white54, fontSize: 14)),
                      Text(
                        selectedSeat ?? 'None',
                        style: GoogleFonts.montserrat(color: selectedSeat == null ? Colors.white54 : luxuryGold, fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: selectedSeat == null ? null : () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 600),
                          pageBuilder: (context, animation, secondaryAnimation) {
                            return FadeTransition(
                              opacity: animation,
                              child: TicketScreen(destination: destination),
                            );
                          },
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: luxuryGold,
                      disabledBackgroundColor: Colors.white.withOpacity(0.1),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text(
                      'Confirm Ticket',
                      style: GoogleFonts.montserrat(color: selectedSeat == null ? Colors.white54 : darkBackground, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeat(BuildContext context, WidgetRef ref, String seatId, String? selectedSeat, List<String> bookedSeats, Color luxuryGold) {
    bool isBooked = bookedSeats.contains(seatId);
    bool isSelected = selectedSeat == seatId;

    return GestureDetector(
      onTap: isBooked ? null : () {
        ref.read(seatSelectionProvider.notifier).selectSeat(seatId);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: isSelected 
              ? luxuryGold 
              : (isBooked ? Colors.white.withOpacity(0.02) : Colors.white.withOpacity(0.1)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
                ? luxuryGold 
                : (isBooked ? Colors.transparent : Colors.white.withOpacity(0.2)),
            width: 2,
          ),
        ),
        child: isBooked 
            ? const Icon(Icons.close, color: Colors.white24, size: 20) 
            : null,
      ),
    );
  }

  Widget _buildLegendItem(String title, Color color, {bool isBooked = false}) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: isBooked ? null : Border.all(color: Colors.white.withOpacity(0.2)),
          ),
        ),
        const SizedBox(width: 8),
        Text(title, style: GoogleFonts.montserrat(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}