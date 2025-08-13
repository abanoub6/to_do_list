import 'package:abanoub/taps/tasks/task_item.dart';
import 'package:abanoub/tasks_provider.dart';
import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:provider/provider.dart';

class Tasks extends StatelessWidget {
  Tasks({super.key});

  @override
  Widget build(BuildContext context) {
    TasksProvider tasksProvider = Provider.of<TasksProvider>(context);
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
              focusedDate: tasksProvider.selectedDate,
              firstDate: DateTime.now().subtract(Duration(days: 30)),
              lastDate: DateTime.now().add(Duration(days: 30)),
              onDateChange: (selDate) {
                tasksProvider.changeSelectedDate(selDate);
                // after you chang the date call the tasks
                tasksProvider.loadTasks();
              },
              selectionMode: SelectionMode.autoCenter(),
              locale: Locale('en'),
              headerOptions: HeaderOptions(headerType: HeaderType.none),
            ),
          ),
          Expanded(
            child:
                tasksProvider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : ListView.builder(
                      padding: EdgeInsets.only(top: 50),
                      itemCount: tasksProvider.tasks.length,
                      itemBuilder:
                          (context, index) =>
                              TaskItem(taskModel: tasksProvider.tasks[index]),
                    ),
          ),
        ],
      ),
    );
  }
}
