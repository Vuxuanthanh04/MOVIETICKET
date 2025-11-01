import 'package:flutter/material.dart';

enum SeatStatus { available, taken, selected }

class CinemaSeat extends StatelessWidget {
  final SeatStatus status;
  final VoidCallback onTap;

  const CinemaSeat({
    super.key,
    this.status = SeatStatus.available,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color getColor() {
      switch (status) {
        case SeatStatus.available:
          return Colors.white24;
        case SeatStatus.taken:
          return Colors.red;
        case SeatStatus.selected:
          return Colors.green;
      }
    }

    return GestureDetector(
      onTap: status == SeatStatus.available || status == SeatStatus.selected
          ? onTap
          : null,
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: getColor(),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.grey.shade700, width: 1),
        ),
      ),
    );
  }
}
