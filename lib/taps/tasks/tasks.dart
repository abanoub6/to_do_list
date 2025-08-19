import 'package:abanoub/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:provider/provider.dart';
import 'package:abanoub/taps/tasks/task_item.dart';
import 'package:abanoub/tasks_provider.dart';

class Tasks extends StatelessWidget {
  Tasks({super.key});

  @override
  Widget build(BuildContext context) {
    TasksProvider tasksProvider = Provider.of<TasksProvider>(context);
    var screenSize = MediaQuery.of(context).size;

    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: screenSize.height * .2,
              width: double.infinity,
              color: Theme.of(context).primaryColor,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 50),
              child: Text(
                "To Do List",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppTheme.white,
                  fontSize: 30,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: screenSize.height * 0.140),
              child: EasyTheme(
                data: EasyTheme.of(context).copyWith(
                  dayBackgroundColor: WidgetStateProperty.all(AppTheme.white),
                  dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return Theme.of(context).primaryColor;
                    } else if (states.contains(WidgetState.disabled)) {
                      return AppTheme.black;
                    }
                    return AppTheme.black;
                  }),
                  currentDayBackgroundColor: WidgetStatePropertyAll(
                    Colors.white70,
                  ),
                  currentDayForegroundColor: WidgetStateProperty.resolveWith((
                    states,
                  ) {
                    if (states.contains(WidgetState.selected)) {
                      return Theme.of(context).primaryColor;
                    } else if (states.contains(WidgetState.disabled)) {
                      return AppTheme.black;
                    }
                    return AppTheme.black;
                  }),
                ),
                child: EasyDateTimeLinePicker(
                  focusedDate: tasksProvider.selectedDate,
                  firstDate: DateTime.now().subtract(Duration(days: 30)),
                  lastDate: DateTime.now().add(Duration(days: 30)),
                  onDateChange: (selDate) {
                    tasksProvider.changeSelectedDate(selDate);
                    tasksProvider.loadTasks();
                  },
                  selectionMode: SelectionMode.autoCenter(),
                  locale: const Locale('en'),
                  headerOptions: const HeaderOptions(
                    headerType: HeaderType.none,
                  ),
                ),
              ),
            ),
          ],
        ),

        Expanded(
          child:
              tasksProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                    padding: const EdgeInsets.only(top: 10),
                    itemCount: tasksProvider.tasks.length,
                    itemBuilder:
                        (context, index) =>
                            TaskItem(taskModel: tasksProvider.tasks[index]),
                  ),
        ),
      ],
    );
  }
}
