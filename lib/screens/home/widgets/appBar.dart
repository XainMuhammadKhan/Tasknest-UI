import 'package:flutter/material.dart';
import 'package:tasknest/constants/assets.dart';

AppBar buildAppBar() {
  return AppBar(
    elevation: 0,
    backgroundColor: Colors.white,
    title: Row(
      children: [
        Container(
          width: 45,
          height: 45,
          margin: EdgeInsets.only(left: 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: avatar,
          ),
        ),
        SizedBox(width: 10),
        Text(
          'Hi, Xain',
          style: TextStyle(
            color: Colors.black,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
    actions: [Icon(Icons.more_vert_sharp, color: Colors.black, size: 40)],
  );
}
