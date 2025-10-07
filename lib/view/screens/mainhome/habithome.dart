import 'package:firecourse/constants/app_color.dart';
import 'package:firecourse/cubit/habit_cubit.dart';
import 'package:firecourse/view/widgets/habit_widget.dart';
import 'package:firecourse/view/widgets/monringeveningwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../widgets/appthemetext.dart';
import '../../widgets/calender.dart';
import 'package:firecourse/view/utils/habit_utils.dart';

class Habithome extends StatefulWidget {


  @override
  State<Habithome> createState() => _HabithomeState();
}

class _HabithomeState extends State<Habithome> {

  DateTime selectedDay = DateTime.now();
  bool ismorningcilicked = true;
  bool iseveningcilicked = false;

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();

    String formattedDate = DateFormat('EEEE d MMMM yyyy').format(now);
    return Scaffold(
      backgroundColor: AppColor.isabelline,
      body: BlocBuilder<HabitsCubit, HabitState>(
        builder: (context, state) {
          if (state is HabitLoading) {
            return CircularProgressIndicator();
          }
          else if (state is HabitLoaded) {
            final todaysHabit = habitsForDay(state.habits, selectedDay);
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 100),
                      Text(
                        formattedDate,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      Appthemetext(
                        fontSize: 30,
                        text: 'Good Morning,Bayan!',
                        color: AppColor.cafe,
                      ),
                      SizedBox(height: 20),
                      OneRowCalendar(
                        initialDay: selectedDay, onDaySelected: (day) {
                        setState(() {
                          selectedDay = day;
                        });
                      },),
                      // morning and evening habit
                      Container(
                        padding: EdgeInsets.all(20),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  ismorningcilicked = true;
                                  iseveningcilicked = false;
                                });
                              },
                              child: Morningeveningwidget(
                                isCompleted: true,
                                morninghabits: true,
                                iscilicked: ismorningcilicked,
                              ),
                            ),
                            SizedBox(width: 20),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  ismorningcilicked = false;
                                  iseveningcilicked = true;
                                });
                              },
                              child: Morningeveningwidget(
                                isCompleted: false,
                                morninghabits: false,
                                iscilicked: iseveningcilicked,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Center(
                    child: Container(
                       padding: EdgeInsets.symmetric(horizontal: 20),
                      height: 160,
                      width: MediaQuery
                          .of(context)
                          .size
                          .width - 40,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          image: DecorationImage(
                              image: AssetImage('assets/images/img_2.png',),
                              fit: BoxFit.cover,
                              colorFilter:ColorFilter.mode(Colors.grey.withOpacity(0.5),BlendMode.srcOver)
                              )
                      ),
                      child: Column(
                             crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(',,',style: TextStyle(fontSize: 60,color: Colors.white),),

                          Appthemetext(text: 'You have to belive in yourself when no one else does.', fontSize: 20, color: Colors.white)
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      'Today Routine',
                      style: TextStyle(
                        fontSize: 25,
                        fontFamily: 'DancingScript',
                        fontWeight: FontWeight.w700,
                        color: AppColor.walnut,
                      ),
                    ),
                  ),
                  // بدل Expanded + ListView --> Column عادي مع ...List.generate

                  Column(

                    children: todaysHabit.isEmpty ? [
                      Center(child: Text('There is no tasks today'),)
                    ] : List.generate(
                      todaysHabit.length,
                          (index) => HabitWidget(habit: todaysHabit[index],dateTime: selectedDay,),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is HabitError) {
            return Center(child: Text(state.message),);
          } else
            return Container();
        },
      ),
    );
  }
}
