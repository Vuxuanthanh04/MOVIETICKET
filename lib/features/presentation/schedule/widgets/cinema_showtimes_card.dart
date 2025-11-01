import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../domain/entities/schedule.dart';
import '../bloc/schedule_state.dart';

class CinemaShowtimesCard extends StatelessWidget {
  final CinemaSchedules cinemaSchedules;
  final Function(ScheduleEntity) onShowtimeSelected;

  const CinemaShowtimesCard({
    super.key,
    required this.cinemaSchedules,
    required this.onShowtimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[850],
      margin: const EdgeInsets.symmetric(vertical: 12.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cinema Name and Address
            Text(
              cinemaSchedules.cinema.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            if (cinemaSchedules.cinema.address != null) ...[
              const SizedBox(height: 4),
              Text(
                cinemaSchedules.cinema.address!,
                style: TextStyle(color: Colors.grey[400]),
              ),
            ],
            const Divider(color: Colors.white24, height: 24),

            // Grid of Showtimes
            Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: cinemaSchedules.schedules.map((schedule) {
                return OutlinedButton(
                  onPressed: () => onShowtimeSelected(schedule),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.redAccent),
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    DateFormat('h:mm a').format(schedule.startTime),
                  ), // e.g., 7:30 PM
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
