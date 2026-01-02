import 'package:flutter/material.dart';
import 'package:tasknest/constants/colors.dart';

class Task {
  IconData? iconData;
  String? title;
  Color? bgColor;
  Color? btnColor;
  Color? iconColor;
  num? left;
  num? done;
  List<Map<String, dynamic>>? desc;
  bool? isLast;
  Task({
    this.iconData,
    this.title,
    this.bgColor,
    this.btnColor,
    this.iconColor,
    this.left,
    this.done,
    this.desc,
    this.isLast,
  });
  static List<Task> generateTasks() {
    return [
      Task(
        iconData: Icons.person_rounded,
        title: "Personal",
        bgColor: kYellowLight,
        btnColor: kYellow,
        iconColor: kYellowDark,
        left: 5,
        done: 2,
        desc: [{
          "title": "Go for a walk",
          "time": "9:00 AM",
          "slot":"9:00 AM - 10:00 AM",
          "tlColor":kRedDark,
          "bgColor":kRedLight,
        },
        {
          "title": "Go to College",
          "time": "10:00 AM",
          "slot":"10:00 AM - 12:00 AM",
          "tlColor":kBlueDark,
          "bgColor":kBlueLight,
        },
        {
          "title": "",
          "time": "11:00 AM",
          "slot":"",
          "tlColor":kBlueDark,
        },
        {
          "title": "",
          "time": "12:00 AM",
          "slot":"",
          "tlColor":Colors.grey.withOpacity(0.3),
        },
        {
          "title": "Call with the Client",
          "time": "1:00 PM",
          "slot":"1:00 PM - 2:00 PM",
          "tlColor":kYellowDark,
          "bgColor":kYellowLight,
        },
        {
          "title": "",
          "time": "2:00 PM",
          "slot":"",
          "tlColor":Colors.grey.withOpacity(0.3),
        },
        {
          "title": "",
          "time": "3:00 PM",
          "slot":"",
          "tlColor":Colors.grey.withOpacity(0.3),
          
        }]
      ),
      Task(
        iconData: Icons.cases_rounded,
        title: "Work",
        bgColor: kRedLight,
        btnColor: kRed,
        iconColor: kRedDark,
        left: 5,
        done: 2,
      ),
      Task(
        iconData: Icons.favorite_rounded,
        title: "Health",
        bgColor: kBlueLight,
        btnColor: kBlue,
        iconColor: kBlueDark,
        left: 5,
        done: 2,
      ),
    ];
  }
}
