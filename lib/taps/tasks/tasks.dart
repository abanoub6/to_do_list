import 'package:abanoub/models/task_model.dart';
import 'package:abanoub/taps/tasks/task_item.dart';
import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';

class Tasks extends StatefulWidget {
  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  DateTime selectedDate = DateTime.now();
  List<TaskModel> tasks = List.generate(
    20,
    (index) => TaskModel(
      taskTitle: 'task$index',
      taskDescription: "description $index",
      dateTime: DateTime.now(),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Theme.of(context).primaryColor,
              ),
            ),
            child: EasyDateTimeLinePicker(
              focusedDate: selectedDate,
              firstDate: DateTime.now().subtract(Duration(days: 30)),
              lastDate: DateTime.now().add(Duration(days: 30)),
              onDateChange: (date) {
                setState(() {
                  selectedDate = date;
                });
              },
              selectionMode: SelectionMode.autoCenter(),
              locale: Locale('en'),
              headerOptions: HeaderOptions(headerType: HeaderType.none),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(top: 50),
              itemCount: 20,
              itemBuilder:
                  (context, index) => TaskItem(taskModel: tasks[index + 1]),
            ),
          ),
        ],
      ),
    );
  }
}
