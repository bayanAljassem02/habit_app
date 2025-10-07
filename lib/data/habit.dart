class Habit {
  final String id;
  final String name;
  final String description;
  final String category;
  final DateTime startDate;
  final DateTime endDate;
  final String repeatPattern;
  final List<String> daysOfWeek;
  final int? dayOfMonth;
  final List<String> completions;
  final DateTime time;

  Habit({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.startDate,
    required this.endDate,
    required this.repeatPattern,
    this.daysOfWeek = const [],
    this.dayOfMonth,
    this.completions = const [],
    required this.time,
  });

  factory Habit.fromMap(String id, Map<String, dynamic> data) {
    return Habit(
      id: id,
      name: data['name'],
      description: data['description'],
      category: data['category'],
      startDate: DateTime.parse(data['startDate']),
      endDate: DateTime.parse(data['endDate']),
      repeatPattern: data['repeatPattern'],
      daysOfWeek: List<String>.from(data['daysOfWeek'] ?? []),
      dayOfMonth: data['dayOfMonth'],
      completions: List<String>.from(data['completions'] ?? []),
      time: DateTime.parse(data['time'])

    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'category': category,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'repeatPattern': repeatPattern,
      'daysOfWeek': daysOfWeek,
      'dayOfMonth': dayOfMonth,
      'completions': completions,
      'time':time.toIso8601String()

    };
  }
}