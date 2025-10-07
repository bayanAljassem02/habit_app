import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

import '../data/habit.dart';

part 'habit_state.dart';

class HabitsCubit extends Cubit<HabitState> {
  HabitsCubit() : super(HabitInitial()) {
    _listenToHabits();
  }

  StreamSubscription? _habitSubscription;

  final CollectionReference habitsRef = FirebaseFirestore.instance
      .collection("users")
      .doc(FirebaseAuth.instance.currentUser!.uid)
      .collection("habitsy");

  void _listenToHabits() {
    _habitSubscription = habitsRef.snapshots().listen((snapshot) {
      final habits = snapshot.docs
          .map((doc) => Habit.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
      emit(HabitLoaded(habits));
    }, onError: (e) {
      emit(HabitError("Failed to load habits: $e"));
    });
  }

  // دوال التعديل/إضافة/حذف
  Future<void> toggleHabitDone(String habitId, DateTime date, bool isDone) async {
    final doc = habitsRef.doc(habitId);
    final dayKey = DateFormat('yyyy-MM-dd').format(date);

    if (isDone) {
      await doc.update({"completions": FieldValue.arrayRemove([dayKey])});
    } else {
      await doc.update({"completions": FieldValue.arrayUnion([dayKey])});
    }

  }

  Future<void> addHabit(Habit habit) async {
    await habitsRef.add(habit.toMap());

  }

  Future<void> deleteHabit(String habitId) async {
    await habitsRef.doc(habitId).delete();

  }

  @override
  Future<void> close() {
    _habitSubscription?.cancel();
    return super.close();
  }
}
