import '../../data/habit.dart';

DateTime _normalize(DateTime d) => DateTime(d.year, d.month, d.day);

bool isHabitOnDay(Habit habit, DateTime day) {
  final selected = _normalize(day);
  final start = _normalize(habit.startDate);
  final end = _normalize(habit.endDate);

  if (selected.isBefore(start) || selected.isAfter(end)) return false;

  switch (habit.repeatPattern) {
    case "Daily":
      return true; // كل يوم بين start و end
    case "weekly":
      return selected.weekday == start.weekday;
    case "monthly":
      return selected.day == start.day;
    case "once":
      return selected == start;
    default:
      return false;
  }
}

List<Habit> habitsForDay(List<Habit> allHabits, DateTime day) {
  return allHabits.where((habit) => isHabitOnDay(habit, day)).toList();
}