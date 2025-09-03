import 'package:abanoub/features/tasks/task_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../../Data/models/task_model.dart';
import '../../Data/providers/tasks_provider.dart';
import '../../Data/providers/user_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../core/app_theme.dart';
import '../../core/firebase_functions.dart';

class TaskItem extends StatefulWidget {
  TaskModel taskModel;

  TaskItem({super.key, required this.taskModel});

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;
    final userId = Provider.of<UserProvider>(
      context,
      listen: false,
    ).preferences.getString("userId");

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 33),
      child: Slidable(
        key: ValueKey(widget.taskModel.id),
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: [
            SlidableAction(
              autoClose: true,
              borderRadius: BorderRadius.circular(15),
              onPressed: (context) => _deleteTask(userId!, context),
              backgroundColor: const Color(0xFFFE4A49),
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: localization.delete,
            ),
          ],
        ),
        child: GestureDetector(
          onLongPress: () {
            Navigator.of(
              context,
            ).pushNamed(TaskDetails.routeName, arguments: widget.taskModel);
          },
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 4,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 15,
              ),
              leading: Container(
                width: 4,
                height: double.infinity,
                color:
                    widget.taskModel.isDone
                        ? Colors.green
                        : Theme.of(context).primaryColor,
              ),
              title: Text(
                widget.taskModel.taskTitle,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color:
                      widget.taskModel.isDone ? Colors.green : AppTheme.primary,
                ),
              ),
              subtitle: Text(
                maxLines: 3,
                widget.taskModel.taskDescription!,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              trailing: GestureDetector(
                onTap: () => _toggleIsDone(userId!),
                child:
                    widget.taskModel.isDone
                        ? const Text(
                          "done!",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                        : Container(
                          height: 34,
                          width: 70,
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deleteTask(String userId, BuildContext context) async {
    final localization = AppLocalizations.of(context)!;
    try {
      await FireBaseFunctions.deleteTaskFromFirebase(
        widget.taskModel.id,
        userId,
      ).timeout(
        const Duration(microseconds: 500),
        onTimeout: () {
          Provider.of<TasksProvider>(context, listen: false).loadTasks(userId);
        },
      );
    } catch (error) {
      Fluttertoast.showToast(msg: localization.somethingwentwrong);
    }
  }

  Future<void> _toggleIsDone(String userId) async {
    final oldValue = widget.taskModel.isDone;
    widget.taskModel.isDone = !oldValue;
    setState(() {});

    try {
      await FireBaseFunctions.editIsDone(userId, widget.taskModel);
    } catch (e) {
      widget.taskModel.isDone = oldValue;
      setState(() {});
      Fluttertoast.showToast(msg: "Failed to update task status");
    }
  }
}
