import 'package:flutter/material.dart';
import 'package:student_essentials/features/timetable/domain/models/schedule_event.dart';

class ScheduleEventCard extends StatelessWidget {
  final ScheduleEvent event;
  final VoidCallback onTap;

  const ScheduleEventCard({
    super.key,
    required this.event,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTimeColumn(context),
              const SizedBox(width: 16),
              _buildColorIndicator(),
              const SizedBox(width: 16),
              Expanded(
                child: _buildEventDetails(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeColumn(BuildContext context) {
    final startHour = event.startTime.hour > 12 ? event.startTime.hour - 12 : event.startTime.hour;
    final startMinute = event.startTime.minute.toString().padLeft(2, '0');
    final startPeriod = event.startTime.hour >= 12 ? 'PM' : 'AM';
    
    final endHour = event.endTime.hour > 12 ? event.endTime.hour - 12 : event.endTime.hour;
    final endMinute = event.endTime.minute.toString().padLeft(2, '0');
    final endPeriod = event.endTime.hour >= 12 ? 'PM' : 'AM';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '$startHour:$startMinute',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        Text(
          startPeriod,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 20,
          width: 1,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2),
        ),
        const SizedBox(height: 4),
        Text(
          '$endHour:$endMinute',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        Text(
          endPeriod,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildColorIndicator() {
    return Container(
      width: 4,
      height: 80,
      decoration: BoxDecoration(
        color: Color(event.color),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildEventDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          event.title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          event.description,
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 16,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
            const SizedBox(width: 4),
            Text(
              event.location,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            if (event.isRecurring) ...[  
              const SizedBox(width: 8),
              Icon(
                Icons.repeat,
                size: 16,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
              const SizedBox(width: 4),
              Text(
                _getRecurringDaysText(),
                style: TextStyle(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  String _getRecurringDaysText() {
    const days = ['', 'M', 'T', 'W', 'Th', 'F', 'S', 'Su'];
    final daysList = event.daysOfWeek.map((day) => days[day]).join(', ');
    return daysList;
  }
}