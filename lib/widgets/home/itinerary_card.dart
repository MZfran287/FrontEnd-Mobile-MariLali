import 'package:flutter/material.dart';

class ItineraryCard extends StatelessWidget {
  const ItineraryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Current itinerary',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('08:00 - 10:00\nKebun Raya'),
                Text('12:00 - 15:00\nTirta Empul'),
                Text('17:00 - 19:00\nTanah Lot'),
              ],
            ),
            const SizedBox(height: 12),
            const LinearProgressIndicator(value: 0.5, minHeight: 6),
            const SizedBox(height: 12),
            Row(
              children: [
                OutlinedButton(onPressed: () {}, child: const Text('New Plan')),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: () {}, child: const Text('Next Day')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
