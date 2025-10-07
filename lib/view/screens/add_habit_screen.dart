import 'package:firecourse/constants/app_color.dart';
import 'package:firecourse/cubit/habit_cubit.dart';
import 'package:firecourse/data/habit.dart';
import 'package:firecourse/services/notifiction_service.dart';
import 'package:firecourse/view/widgets/add_habit_textfield.dart';
import 'package:firecourse/view/widgets/appthemetext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../constants/categories.dart';
import '../widgets/datepickerwidget.dart';
import '../widgets/time_picker_widget.dart';

class Addhabitscreen extends StatefulWidget {
  @override
  State<Addhabitscreen> createState() => _AddhabitscreenState();
}

class _AddhabitscreenState extends State<Addhabitscreen> {
  final String userId = "user123";
  List<IconData> icons = [
    Icons.spa_outlined,
    Icons.local_cafe_sharp,
    Icons.menu_book_sharp,
    Icons.fastfood,
    Icons.sports_baseball,
    Icons.access_alarm,
    Icons.menu_book_sharp,
    Icons.fastfood,
  ];
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(Duration(days: 7));
  List system = ['Once','Daily', 'weekly'];
  List onmoricon = [Icons.sunny, Icons.nightlight_round];
  int systemindex = 0;
  int categoryindex = 0;
  int time = 0;
  List timelist = ['Morning', 'Evening'];
  final TextEditingController titleHabitController = TextEditingController();
  final TextEditingController descriptionHabitController =
      TextEditingController();
  TimeOfDay _selectedTime = TimeOfDay.now();
  @override
  void dispose() {
    // TODO: implement dispose
    titleHabitController.dispose();
    descriptionHabitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return
       Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Appthemetext(
                  text: 'Add Habit',
                  fontSize: 30,
                  color: AppColor.cafe,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                'Habit Title :',
                style: TextStyle(
                    color: AppColor.cafe,
                    fontSize: 20,
                    fontFamily: 'DancingScript'),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColor.walnut.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12)),
                margin: EdgeInsets.symmetric(horizontal: 0),
                child: ListTile(
                  title: TextFormField(

                    controller: titleHabitController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      border:InputBorder.none ,
                      counter: Container(),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Habit Description :',
                style: TextStyle(
                    color: AppColor.cafe,
                    fontSize: 20,
                    fontFamily: 'DancingScript'),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColor.walnut.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12)),
                margin: EdgeInsets.symmetric(horizontal: 0),
                child: ListTile(
                  title: TextFormField(

                    controller: descriptionHabitController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      border:InputBorder.none ,
                      counter: Container(),
                    ),
                  ),
                ),
              ),SizedBox(height: 10,),
              Text(
                'Choose Activity :',
                style: TextStyle(
                    color: AppColor.cafe,
                    fontSize: 24,
                    fontFamily: 'DancingScript'),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                height: 150,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(20)),
                child: GridView.builder(
                    itemCount: 8,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 1.3),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            categoryindex = index;
                          });
                        },
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                              color: categoryindex == index
                                  ? AppColor.dun
                                  : AppColor.isabelline,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: AppColor.cafe)),
                          child: Center(
                            child: Icon(habitCategories[index]['icon']),
                          ),
                        ),
                      );
                    }),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                'Repeat',
                style: TextStyle(
                    color: AppColor.cafe,
                    fontSize: 24,
                    fontFamily: 'DancingScript'),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 90,
                child: ListView.builder(
                    itemCount: 3,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            systemindex = index;
                          });
                        },
                        child: Container(
                          height: 60,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: systemindex == index
                                  ? AppColor.dun
                                  : AppColor.isabelline,
                              borderRadius: BorderRadius.circular(25)),
                          width: (MediaQuery.of(context).size.width / 2) - 100,
                          child: Center(
                            child: Appthemetext(
                              text: system[index],
                              fontSize: 20,
                              color: AppColor.cafe,
                            ),
                          ),
                        ),
                      );
                    }),
              ),
              Text(
                'on:',
                style: TextStyle(
                    color: AppColor.cafe,
                    fontSize: 24,
                    fontFamily: 'DancingScript'),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 90,
                child: ListView.builder(
                    itemCount: 2,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            time = index;
                          });
                        },
                        child: Container(
                          height: 60,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              border: time == index
                                  ? Border.all(color: Colors.white)
                                  : Border.all(color: AppColor.walnut),
                              color: time == index
                                  ? Colors.white
                                  : AppColor.isabelline,
                              borderRadius: BorderRadius.circular(25)),
                          width: (MediaQuery.of(context).size.width / 2) - 50,
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Appthemetext(
                                    text: timelist[index],
                                    fontSize: 20,
                                    color: AppColor.cafe,
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Icon(
                                    onmoricon[index],
                                    color: Colors.amber,
                                    size: 8,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Appthemetext(
                      text: 'Remained me at specific time',
                      fontSize: 16,
                      color: Colors.black),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => TimePickerWidget(
                          initialTime: _selectedTime,
                          onTimeSelected: (newTime) {
                            setState(() {
                              _selectedTime = newTime;
                            });
                          },
                        ),
                      );
                    },
                    child: Container(
                      width: 70,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey.shade300,
                      ),
                      child: const Center(
                        child: Text('Time'),
                      ),
                    ),
                  )


                ],
              ),
              Container(
                width: double.infinity,
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                padding: const EdgeInsets.all(10),
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Start Date: ${_startDate.day}/${_startDate.month}/${_startDate.year}',
                      style: const TextStyle(color: Colors.black),
                    ),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (_) => DatePickerWidget(
                            initialDate: _startDate,
                            onDateSelected: (newDate) {
                              setState(() {
                                _startDate = newDate;
                              });
                            },
                          ),
                        );
                      },
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade300,
                        ),
                        child: const Center(
                          child: Text('Date'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                padding: const EdgeInsets.all(10),
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'End Date: ${_endDate.day}/${_endDate.month}/${_endDate.year}',
                      style: const TextStyle(color: Colors.black),
                    ),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (_) => DatePickerWidget(
                            initialDate: _endDate,
                            onDateSelected: (newDate) {
                              setState(() {
                                _endDate = newDate;
                              });
                            },
                          ),
                        );
                      },
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade300,
                        ),
                        child: const Center(
                          child: Text('Date'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 40,
              ),
              InkWell(
                onTap: () {},
                child: Center(
                  child: InkWell(
                    onTap: ()async {
                      DateTime habitTime=DateTime(
                        _startDate.year,
                        _startDate.month,
                        _startDate.day,
                        _selectedTime.hour,
                        _selectedTime.minute
                      );
                      final habit = Habit(
                          id: "",
                          description: descriptionHabitController.text,
                          name: titleHabitController.text,
                          category: habitCategories[categoryindex]['name'],
                          startDate: _startDate,
                          endDate: _endDate,
                          repeatPattern: system[systemindex],
                          time:habitTime


                      );


                      await NotificationService.scheduleHabitNotification( habitId:habit.id, habitName:  habit.name, habitTime: habit.time, endDate: _endDate,repeatType: system[systemindex] );
                      context.read<HabitsCubit>().addHabit(habit);
                      print('object');
                      setState(() {
                        titleHabitController.clear();
                        descriptionHabitController.clear();
                        systemindex = 0;
                        categoryindex = 0;
                        time = 0;
                        _startDate = DateTime.now();
                        _endDate = DateTime.now().add(Duration(days: 7));
                      });
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          backgroundColor: AppColor.dun.withOpacity(0.2),
                          content: Appthemetext(
                            text: 'Habit Added Successfully',
                            fontSize: 20,
                            color: AppColor.cafe,
                          )));
                    },
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20)),
                      child: Center(
                          child: Appthemetext(
                              text: 'Add Habit',
                              fontSize: 20,
                              color: Colors.white)),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),

    );
  }
}
