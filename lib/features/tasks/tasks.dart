import 'package:abanoub/Data/providers/user_provider.dart';
import 'package:abanoub/features/tasks/task_item.dart';
import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:provider/provider.dart';
import 'package:abanoub/Data/providers/tasks_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../core/app_theme.dart';
import '../../core/localization _provider.dart';

class Tasks extends StatelessWidget {
  const Tasks({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;
    final userId = Provider.of<UserProvider>(
      context,
    ).preferences.getString("userId");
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
              padding: const EdgeInsetsDirectional.only(start: 20, top: 50),
              child: Text(
                localization.todolist,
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
                    tasksProvider.loadTasks(userId!);
                  },
                  selectionMode: SelectionMode.autoCenter(),
                  locale: Locale(
                    Provider.of<LocalizationProvider>(context).isArabic
                        ? "ar"
                        : "en",
                  ),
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
