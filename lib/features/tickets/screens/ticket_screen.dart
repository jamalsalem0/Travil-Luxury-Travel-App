import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/destination_model.dart';
import '../widgets/folding_ticket_3d.dart';

class TicketScreen extends StatelessWidget {
  final Destination destination;

  const TicketScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    const Color darkBackground = Color(0xFF0F0F0F);

    return Scaffold(
      backgroundColor: darkBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Your Ticket',
          style: GoogleFonts.playfairDisplay(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: FoldingTicket3D(destination: destination),
      ),
    );
  }
}