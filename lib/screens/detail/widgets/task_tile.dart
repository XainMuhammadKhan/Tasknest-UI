import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child:Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Tasks",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(children: [Text('TimeLine',
            style: TextStyle(color: Colors.grey[700],fontWeight: FontWeight.bold),),
            Icon(Icons.keyboard_arrow_down_outlined)
            ],),
          )
        ],),
    );
  }
}