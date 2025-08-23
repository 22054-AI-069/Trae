import 'package:flutter/material.dart';

class TimeIndicator extends StatelessWidget {
  final DateTime time;

  const TimeIndicator({
    super.key,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final hour = time.hour > 12 ? time.hour - 12 : time.hour;
    final hourString = hour == 0 ? '12' : hour.toString();
    final minuteString = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$hourString:$minuteString $period',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 1,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }
}