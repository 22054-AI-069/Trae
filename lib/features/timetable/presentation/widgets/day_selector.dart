import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DaySelector extends StatefulWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;

  const DaySelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<DaySelector> createState() => _DaySelectorState();
}

class _DaySelectorState extends State<DaySelector> {
  late PageController _pageController;
  late List<DateTime> _visibleDates;
  final int _daysToShow = 7;

  @override
  void initState() {
    super.initState();
    _initDates();
  }

  @override
  void didUpdateWidget(DaySelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      _initDates();
    }
  }

  void _initDates() {
    // Get the start of the week (Monday) for the selected date
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    
    // Calculate the start date (today - 3 days)
    final startDate = today.subtract(Duration(days: 3));
    
    // Generate 7 days centered around today
    _visibleDates = List.generate(
      _daysToShow,
      (index) => startDate.add(Duration(days: index)),
    );
    
    // Initialize page controller to show the current date
    final initialPage = _visibleDates.indexWhere(
      (date) => _isSameDay(date, widget.selectedDate),
    );
    
    _pageController = PageController(
      initialPage: initialPage != -1 ? initialPage : 3, // Default to middle (today) if not found
      viewportFraction: 0.2,
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          widget.onDateSelected(_visibleDates[index]);
        },
        itemCount: _visibleDates.length,
        itemBuilder: (context, index) {
          final date = _visibleDates[index];
          final isSelected = _isSameDay(date, widget.selectedDate);
          final isToday = _isSameDay(date, DateTime.now());
          
          return _buildDayItem(context, date, isSelected, isToday);
        },
      ),
    );
  }

  Widget _buildDayItem(BuildContext context, DateTime date, bool isSelected, bool isToday) {
    final dayFormat = DateFormat('E'); // Abbreviated day name (e.g., Mon)
    final dateFormat = DateFormat('d'); // Day number (e.g., 15)
    
    return GestureDetector(
      onTap: () => widget.onDateSelected(date),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primaryContainer
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isToday && !isSelected
              ? Border.all(color: Theme.of(context).colorScheme.primary, width: 2)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dayFormat.format(date),
              style: TextStyle(
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : isToday
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurface,
                fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : isToday
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Colors.transparent,
              ),
              child: Center(
                child: Text(
                  dateFormat.format(date),
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).colorScheme.onPrimary
                        : isToday
                            ? Theme.of(context).colorScheme.onPrimaryContainer
                            : Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}