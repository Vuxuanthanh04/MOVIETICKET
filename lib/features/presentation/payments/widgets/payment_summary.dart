import 'package:flutter/material.dart';
import '../../../domain/entities/booking.dart';

class PaymentSummary extends StatelessWidget {
  final BookingEntity booking;

  const PaymentSummary({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final totalAmount = booking.seats.fold<int>(
      0,
      (sum, seat) => sum + seat.price,
    );
    final seatCount = booking.seats.length;
    final seatLabels = booking.seats.map((s) => s.seatId).join(', ');

    return Card(
      color: Colors.grey[850],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Booking Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Divider(color: Colors.white24, height: 24),
            _buildSummaryRow("Seats:", "($seatCount) $seatLabels"),
            _buildSummaryRow(
              "Total Price:",
              "\$${(totalAmount / 1000).toStringAsFixed(0)}k",
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, color: Colors.grey[400])),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
