import 'package:abanoub/app_theme.dart';
import 'package:abanoub/firebase_functions.dart';
import 'package:abanoub/models/task_model.dart';
import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../tasks_provider.dart';

class TaskButtomSheet extends StatefulWidget {
  @override
  State<TaskButtomSheet> createState() => _TaskButtomSheetState();
}

class _TaskButtomSheetState extends State<TaskButtomSheet> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    TasksProvider tasksProvider = Provider.of<TasksProvider>(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Text(
                "add new task",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: AppTheme.black),
              ),
              DefaultTextField(
                hintText: "enter task title",
                controller: titleController,
                // the value is the string which  the user is typing
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "please enter task title";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 40),
              DefaultTextField(
                hintText: "enter task description ",
                controller: descriptionController,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "please enter task description";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 40),
              Text(
                "Selected date",
                style: Theme.of(context).textTheme.titleSmall,
              ),
              InkWell(
                child: Text(
                  "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppTheme.black),
                ),
                onTap: () async {
                  DateTime? date = (await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    // التاريخ اللي هيفتح عليه
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(Duration(days: 30)),
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                  ));
                  setState(() {
                    if (date != null) selectedDate = date;
                  });
                },
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.1),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width * 0.6, 52),
                  backgroundColor: Theme.of(context).primaryColor,
                ),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    addTask(
                      TaskModel(
                        taskTitle: titleController.text.trim(),
                        taskDescription: descriptionController.text.trim(),
                        dateTime: selectedDate,
                      ),
                    );
                    titleController.clear();
                    descriptionController.clear();

                    Navigator.pop(context);
                  }
                },
                child: Text(
                  "submit",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppTheme.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void addTask(TaskModel task) {
    FireBaseFunctions.addTaskToFirebase(
          task,
          // لو حبيت تحط مهلة زمنية، تستخدم .timeout()
        )
        .timeout(
          Duration(microseconds: 500),
          // لو اخد اقل من الوقت
          onTimeout: () {
            Provider.of<TasksProvider>(context, listen: false).loadTasks();
            Fluttertoast.showToast(
              msg: "task added successfully ",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIosWeb: 5,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0,
            );
          },
        )
        // لو اخد اكتر من الوقت
        .catchError((_) {
          Fluttertoast.showToast(
            msg: "something went wrong",
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 5,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        });
  }
}
