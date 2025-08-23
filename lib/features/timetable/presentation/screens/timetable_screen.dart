import 'package:flutter/material.dart';
import 'package:student_essentials/features/timetable/domain/models/schedule_event.dart';
import 'package:student_essentials/features/timetable/presentation/widgets/day_selector.dart';
import 'package:student_essentials/features/timetable/presentation/widgets/schedule_event_card.dart';
import 'package:student_essentials/features/timetable/presentation/widgets/time_indicator.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  late DateTime _selectedDate;
  late List<ScheduleEvent> _events;
  late List<ScheduleEvent> _filteredEvents;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _loadDummyEvents();
    _filterEventsByDate();
  }

  void _loadDummyEvents() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    _events = [
      ScheduleEvent(
        id: '1',
        title: 'Data Structures',
        description: 'Lecture on Binary Trees',
        location: 'Room 101',
        startTime: DateTime(today.year, today.month, today.day, 9, 0),
        endTime: DateTime(today.year, today.month, today.day, 10, 30),
        color: Colors.blue.value,
        isRecurring: true,
        daysOfWeek: [1, 3, 5], // Monday, Wednesday, Friday
      ),
      ScheduleEvent(
        id: '2',
        title: 'Algorithms',
        description: 'Graph Algorithms',
        location: 'Room 202',
        startTime: DateTime(today.year, today.month, today.day, 11, 0),
        endTime: DateTime(today.year, today.month, today.day, 12, 30),
        color: Colors.green.value,
        isRecurring: true,
        daysOfWeek: [1, 3], // Monday, Wednesday
      ),
      ScheduleEvent(
        id: '3',
        title: 'Database Systems',
        description: 'SQL Queries',
        location: 'Lab 305',
        startTime: DateTime(today.year, today.month, today.day, 14, 0),
        endTime: DateTime(today.year, today.month, today.day, 15, 30),
        color: Colors.orange.value,
        isRecurring: true,
        daysOfWeek: [2, 4], // Tuesday, Thursday
      ),
      ScheduleEvent(
        id: '4',
        title: 'AI Fundamentals',
        description: 'Machine Learning Basics',
        location: 'Room 405',
        startTime: DateTime(today.year, today.month, today.day, 16, 0),
        endTime: DateTime(today.year, today.month, today.day, 17, 30),
        color: Colors.purple.value,
        isRecurring: true,
        daysOfWeek: [2, 4], // Tuesday, Thursday
      ),
      ScheduleEvent(
        id: '5',
        title: 'Project Meeting',
        description: 'Group Project Discussion',
        location: 'Study Room 2',
        startTime: DateTime(today.year, today.month, today.day, 18, 0),
        endTime: DateTime(today.year, today.month, today.day, 19, 0),
        color: Colors.red.value,
        isRecurring: false,
        daysOfWeek: [],
      ),
    ];
  }

  void _filterEventsByDate() {
    final dayOfWeek = _selectedDate.weekday; // 1 = Monday, 7 = Sunday
    
    setState(() {
      _filteredEvents = _events.where((event) {
        if (event.isRecurring) {
          return event.daysOfWeek.contains(dayOfWeek);
        } else {
          final eventDate = DateTime(
            event.startTime.year,
            event.startTime.month,
            event.startTime.day,
          );
          final selectedDate = DateTime(
            _selectedDate.year,
            _selectedDate.month,
            _selectedDate.day,
          );
          return eventDate.isAtSameMomentAs(selectedDate);
        }
      }).toList();

      // Sort by start time
      _filteredEvents.sort((a, b) => a.startTime.compareTo(b.startTime));
    });
  }

  void _onDateSelected(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
    _filterEventsByDate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Timetable'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: _showCalendar,
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterOptions,
          ),
        ],
      ),
      body: Column(
        children: [
          DaySelector(
            selectedDate: _selectedDate,
            onDateSelected: _onDateSelected,
          ),
          Expanded(
            child: _filteredEvents.isEmpty
                ? _buildEmptyState()
                : _buildScheduleList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewEvent,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_available,
            size: 64,
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No events scheduled',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap + to add a new event',
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredEvents.length,
      itemBuilder: (context, index) {
        final event = _filteredEvents[index];
        final isFirstEvent = index == 0;
        final isLastEvent = index == _filteredEvents.length - 1;
        final previousEventEndTime = isFirstEvent
            ? null
            : _filteredEvents[index - 1].endTime;

        return Column(
          children: [
            if (isFirstEvent || _hasTimeBetweenEvents(previousEventEndTime!, event.startTime))
              TimeIndicator(time: event.startTime),
            ScheduleEventCard(
              event: event,
              onTap: () => _viewEventDetails(event),
            ),
            if (isLastEvent) TimeIndicator(time: event.endTime),
          ],
        );
      },
    );
  }

  bool _hasTimeBetweenEvents(DateTime previousEnd, DateTime currentStart) {
    // Check if there's at least 30 minutes between events
    return currentStart.difference(previousEnd).inMinutes >= 30;
  }

  void _showCalendar() {
    showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    ).then((date) {
      if (date != null) {
        _onDateSelected(date);
      }
    });
  }

  void _showFilterOptions() {
    // TODO: Implement filter options
  }

  void _viewEventDetails(ScheduleEvent event) {
    // TODO: Navigate to event details screen
    // context.push('/timetable/event/${event.id}');
  }

  void _addNewEvent() {
    // TODO: Navigate to event creation screen
    // context.push('/timetable/create');
  }
}