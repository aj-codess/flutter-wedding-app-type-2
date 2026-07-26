import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _schedule = [
    {'time': '2:00 PM', 'event': 'Guests Arrive & Seated'},
    {'time': '2:30 PM', 'event': 'Ceremony Begins'},
    {'time': '3:30 PM', 'event': 'Photos & Cocktail Hour'},
    {'time': '5:00 PM', 'event': 'Reception & Dinner'},
    {'time': '7:30 PM', 'event': 'First Dance'},
    {'time': '8:00 PM', 'event': 'Party!'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(title: const Text('About Us')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: CircleAvatar(
                radius: 42,
                backgroundColor: AppTheme.blush,
                child: Icon(Icons.favorite, color: AppTheme.rose, size: 34),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Our Story',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'We met on a rainy Tuesday in Accra, both reaching for the '
              'last jollof plate at a friend\'s birthday lunch. Five years, '
              'countless trips, and one very nervous proposal later, we\'re '
              'so happy to finally celebrate with the people we love most.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            const _SectionDivider(),
            const SizedBox(height: 24),
            Text(
              'Venue',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Labadi Beach Gardens\n12th December 2026',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            const _SectionDivider(),
            const SizedBox(height: 24),
            Text(
              'Schedule of Events',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ..._schedule.map((item) => _ScheduleRow(
                  time: item['time']!,
                  event: item['event']!,
                )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 60,
        height: 3,
        decoration: BoxDecoration(
          color: AppTheme.gold,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  const _ScheduleRow({required this.time, required this.event});

  final String time;
  final String event;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              time,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppTheme.deepRose,
              ),
            ),
          ),
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: const BoxDecoration(
              color: AppTheme.gold,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(event, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
