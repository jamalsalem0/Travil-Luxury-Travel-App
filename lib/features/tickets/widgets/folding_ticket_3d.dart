import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'package:flutter_riverpod/flutter_riverpod.dart'; 
import '../../../models/destination_model.dart';
import '../../booking/providers/seat_provider.dart'; 

class FoldingTicket3D extends ConsumerStatefulWidget {
  final Destination destination;

  const FoldingTicket3D({super.key, required this.destination});

  @override
  ConsumerState<FoldingTicket3D> createState() => _FoldingTicket3DState();
}

class _FoldingTicket3DState extends ConsumerState<FoldingTicket3D> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _foldAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200), 
    );

    _foldAnimation = Tween<double>(
      begin: -math.pi / 2,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut, 
    ));

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedSeat = ref.watch(seatSelectionProvider) ?? 'N/A';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTopHalf(selectedSeat),
        
        AnimatedBuilder(
          animation: _foldAnimation,
          builder: (context, child) {
            return Transform(
              alignment: Alignment.topCenter, 
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002) 
                ..rotateX(_foldAnimation.value), 
              child: child,
            );
          },
          child: _buildBottomHalf(),
        ),
      ],
    );
  }

  Widget _buildTopHalf(String seat) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildFlightCode('CAI', 'Cairo'),
              const Icon(Icons.flight_takeoff, color: Color(0xFFC8A96B), size: 30),
              _buildFlightCode(widget.destination.name.substring(0, 3).toUpperCase(), widget.destination.name),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoColumn('DATE', '14 Nov'),
              _buildInfoColumn('TIME', '09:00 AM'),
              _buildInfoColumn('SEAT', seat),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomHalf() {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xFFF8F8F8),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: Offset(0, 10),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: List.generate(
              20,
              (index) => Expanded(
                child: Container(
                  height: 2,
                  color: index % 2 == 0 ? Colors.grey[300] : Colors.transparent,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PASSENGER', style: GoogleFonts.montserrat(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Jamal', style: GoogleFonts.playfairDisplay(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Text('TOTAL PRICE', style: GoogleFonts.montserrat(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('\$${widget.destination.price.toInt()}', style: GoogleFonts.montserrat(color: const Color(0xFFC8A96B), fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
              const Icon(Icons.qr_code_2, size: 80, color: Colors.black87),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFlightCode(String code, String city) {
    return Column(
      children: [
        Text(code, style: GoogleFonts.montserrat(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)),
        Text(city, style: GoogleFonts.montserrat(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildInfoColumn(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.montserrat(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black, fontWeight: FontWeight.bold)),
      ],
    );
  }
}