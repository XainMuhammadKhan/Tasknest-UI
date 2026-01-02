import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:tasknest/models/task.dart';
import 'package:tasknest/screens/detail/detail.dart';

class Tasks extends StatelessWidget {
  Tasks({super.key});
  final tasksList = Task.generateTasks();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: GridView.builder(
        itemCount: tasksList.length + 1,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) => index == tasksList.length
            ? _buildAddTask()
            : _buildTask(context, tasksList[index]),
      ),
    );
  }

  Widget _buildAddTask() {
    return DottedBorder(
      child: Center(
        child: Text(
          '+Add Task',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildTask(BuildContext context, Task task) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Detail(task: task,)));
      },
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: task.bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(task.iconData, color: task.iconColor, size: 35),
                SizedBox(height: 12),
                Text(
                  task.title!,
                  style: TextStyle(
                    color:
                        ThemeData.estimateBrightnessForColor(
                              task.bgColor ?? Colors.white,
                            ) ==
                            Brightness.dark
                        ? Colors.white
                        : Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Wrap(
              spacing: 5,
              runSpacing: 5,
              children: [
                _buildTaskStatus(
                  task.btnColor!,
                  task.iconColor!,
                  '${task.left} left',
                ),
                _buildTaskStatus(
                  Colors.white,
                  task.iconColor!,
                  '${task.done} done',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskStatus(Color bgColor, Color txColor, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: txColor),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
