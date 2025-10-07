import 'package:dotted_border/dotted_border.dart';
import 'package:firecourse/constants/categories.dart';
import 'package:firecourse/cubit/habit_cubit.dart';
import 'package:firecourse/data/habit.dart';
import 'package:firecourse/view/widgets/appthemetext.dart';
import 'package:firecourse/view/widgets/dashed_costum_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../constants/app_color.dart';
class HabitWidget extends StatefulWidget {
  Habit habit;
  DateTime dateTime;
  HabitWidget({required this.habit,required this.dateTime});

  @override
  State<HabitWidget> createState() => _HabitWidgetState();
}

class _HabitWidgetState extends State<HabitWidget> {
  @override
  Widget build(BuildContext context) {
    int _categoryindex=habitCategories.indexWhere((element) => element['name']==widget.habit.category);
    final today = widget.dateTime;
    final todayKey = DateFormat('yyyy-MM-dd').format(today);
    bool isDone = widget.habit.completions.contains(todayKey);

    return GestureDetector(
      onTap: () {},
      child: AnimatedContainer(
        height: 120,
        padding: EdgeInsets.symmetric(vertical:3),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(
          color:isDone?AppColor.dun.withOpacity(0.5): Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: Offset(0, 4),
              blurRadius: 10,
            ),
          ],
        ),
        child: ListTile(
          trailing:   GestureDetector(
            onTap: () {
              context.read<HabitsCubit>().toggleHabitDone(widget.habit.id, today, isDone);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isDone
                      ? "habit  not achived ${widget.habit.name}"
                      : "habit  achived ${widget.habit.name}"),

                ),


              );


     // taskProvider.toggleComplete(task.id);
      },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 600),
          decoration: BoxDecoration(
            color:isDone?AppColor.cafe:  Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color:AppColor.cafe, width: 0.8),
          ),
          child: Icon(Icons.check, color: Colors.white),
        ),
      ),
          leading: GestureDetector(
            onTap: () {

            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 600),
              decoration: BoxDecoration(


              ),
              child:DottedBorder(
                color: AppColor.dun,
                strokeWidth: 1.3,
                dashPattern: [4,4],
                radius: Radius.circular(40),
                borderType: BorderType.RRect,

                child: Container(
                  margin: EdgeInsets.all(2),
                  width: 50,
                  height: 400,
                  decoration: BoxDecoration(
borderRadius: BorderRadius.circular(40),
                      image: DecorationImage(
                        
                          image: AssetImage(habitCategories[_categoryindex]['image'],),
                          fit: BoxFit.cover,
                         // colorFilter:ColorFilter.mode(Colors.grey.withOpacity(),BlendMode.srcOver)
                      )
                  ),
                ),
              ),
            ),
          ),
          title: Padding(
            padding: EdgeInsets.only(bottom: 5, top: 10),
            child: Text(
             widget.habit.name,
              style: TextStyle(
                color:isDone?AppColor.walnut: AppColor.cafe,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${widget.habit.description}",
                style: TextStyle(
                  color:isDone?AppColor.walnut:Colors.black,
                  fontWeight: FontWeight.w300,
                ),
              ),
          SizedBox(height: 8,),
      Row( children:[
      isDone? Container()  : Container(
            padding:    EdgeInsets.all(5),
            height: 25,
           width:  50  ,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: Colors.grey.shade200
            ),
            child: Row(
              children: [ Text(
                DateFormat('hh:mm ').format(DateTime.now()),
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
              Icon(Icons.notifications_on_rounded,color:AppColor.walnut,size:12 ,)],
            ),
          ),
        SizedBox(width: 5,),
        isDone? Container()  :  Container(
          padding:    EdgeInsets.all(5),
          height: 20,
          width:  40  ,
          decoration: BoxDecoration(
            color: AppColor.amber.withOpacity(0.3),
            borderRadius: BorderRadius.circular(9)
          ),
          child: Appthemetext(text: 'habit',fontSize: 9,color: AppColor.amber,),
        )
  ]   )
          /*    Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('hh:mm a').format(DateTime.now()),
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        DateFormat.yMMMEd().format(DateTime.now()),
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      )
                    ],
                  ),
                )
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
