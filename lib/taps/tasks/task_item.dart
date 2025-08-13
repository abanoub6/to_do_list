import 'package:abanoub/models/task_model.dart';
import 'package:flutter/material.dart';

import '../../app_theme.dart';

class TaskItem extends StatelessWidget {
  TaskModel taskModel;
  TaskItem({required this.taskModel});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 33),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        leading: Container(
          width: 4,
          height: double.infinity,
          color: Theme.of(context).primaryColor,
        ),
        title: Text(
          taskModel.taskTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Text(
          taskModel.taskDescription,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        trailing: Container(
          height: 34,
          width: 70,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(Icons.check, color: Colors.white, size: 35),
        ),
      ),
    );
  }
}
