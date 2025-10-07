import 'package:firecourse/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class OneRowCalendar extends StatefulWidget {
 final Function (DateTime) onDaySelected;
 final DateTime initialDay;
 const OneRowCalendar({super.key, required this.initialDay,required this.onDaySelected});

  @override
  State<OneRowCalendar> createState() => _OneRowCalendarState();
}

class _OneRowCalendarState extends State<OneRowCalendar> {
 late DateTime focusedDay ;
  DateTime? selectedDay;
@override
  void initState() {
    focusedDay=widget.initialDay;
     selectedDay=widget.initialDay;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      child: TableCalendar(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: focusedDay,
        calendarFormat: CalendarFormat.week,
        availableCalendarFormats: const {
          CalendarFormat.week: 'Week',
        },
        selectedDayPredicate: (day) => isSameDay(selectedDay, day),
        onDaySelected: (day, focus) {
          setState(() {
            selectedDay = day;
            focusedDay = focus;
          });
          widget.onDaySelected(day);
        },
        headerVisible: false,
        daysOfWeekVisible: false,
        // 🎯 هون التخصيص
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) {
            return _buildDayCell(day, false);
          },
          todayBuilder: (context, day, focusedDay) {
            return _buildDayCell(day, false, isToday: true);
          },
          selectedBuilder: (context, day, focusedDay) {
            return _buildDayCell(day, true);
          },
        ),
      ),
    );
  }

  Widget _buildDayCell(DateTime day, bool isSelected, {bool isToday = false}) {
    final textColor = isSelected ? Colors.white : Colors.black;

    return SizedBox.expand( // ✅ تاخد مساحة الخلية كاملة بدون ما تكبر
      child: Container(
        margin: const EdgeInsets.all(2), // فراغ بسيط وما يضغط الخلية
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.black
              : (isToday ?Colors.white : Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _getWeekDay(day),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "${day.day}",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
  String _getWeekDay(DateTime day) {
    switch (day.weekday) {
      case DateTime.monday:
        return "Mon";
      case DateTime.tuesday:
        return "Tue";
      case DateTime.wednesday:
        return "Wen";
      case DateTime.thursday:
        return "Thr";
      case DateTime.friday:
        return "Fri";
      case DateTime.saturday:
        return "Sat";
      case DateTime.sunday:
        return "Sun";
      default:
        return "";
    }
  }
}