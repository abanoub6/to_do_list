import 'package:abanoub/firebase_functions.dart';
import 'package:abanoub/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../app_theme.dart';
import '../../tasks_provider.dart';

class TaskItem extends StatelessWidget {
  TaskModel taskModel;

  TaskItem({required this.taskModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 33),
      child: Slidable(
        key: const ValueKey(0),
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: [
            // A SlidableAction can have an icon and/or a label.
            SlidableAction(
              autoClose: true,
              borderRadius: BorderRadius.circular(15),
              onPressed:
                  (context) => FireBaseFunctions.deleteTaskFromFirebase(
                        taskModel.id,
                      )
                      .timeout(
                        Duration(microseconds: 500),
                        // لو اخد اكتر من الوقت لاكن بما ان هنا اوفلاين فش هياخد وقت فمش عاوزه يقعد يحاول يبعت للسيرفر
                        onTimeout: () {
                          Provider.of<TasksProvider>(
                            context,
                            listen: false,
                          ).loadTasks();
                        },
                      )
                      .catchError((error) {
                        Fluttertoast.showToast(msg: "something went wrong");
                        print(
                          "jjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjj",
                        );
                        print(error);
                      }),
              backgroundColor: Color(0xFFFE4A49),
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Delete',
            ),
          ],
        ),

        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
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
              maxLines: 3,
              taskModel.taskDescription,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            trailing: InkWell(
              onTap: () {},
              child: Container(
                height: 34,
                width: 70,
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.check, color: Colors.white, size: 35),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
