import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class SeatNotifier extends StateNotifier<String?> {
  SeatNotifier() : super(null); 

  void selectSeat(String seatId) {
    if (state == seatId) {
      state = null;
    } else {
      state = seatId;
    }
  }
}

final seatSelectionProvider = StateNotifierProvider<SeatNotifier, String?>((ref) {
  return SeatNotifier();
});

final bookedSeatsProvider = Provider<List<String>>((ref) {
  return ['1A', '1B', '2C', '2D', '4A', '5D', '7B', '7C'];
});