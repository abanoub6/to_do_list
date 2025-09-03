import 'package:abanoub/app_theme.dart';
import 'package:abanoub/firebase_functions.dart';
import 'package:abanoub/models/task_model.dart';
import 'package:abanoub/widgets/custtom_elevated_buttton.dart';
import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../tasks_provider.dart';
import '../../user_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TaskButtomSheet extends StatefulWidget {
  const TaskButtomSheet({super.key});

  @override
  State<TaskButtomSheet> createState() => _TaskButtomSheetState();
}

class _TaskButtomSheetState extends State<TaskButtomSheet> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final localization = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(
        /// ViewInsets.bottom بتجيب بشكل ديماميك طول ال كيبورد سواء مفتوحه او مقفوله
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.5,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Text(
                  localization.add_new_task,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                DefaultTextField(
                  hintText: localization.enter_task_title,
                  controller: titleController,
                  // the value is the string which  the user is typing
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return localization.field_required;
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 40),
                DefaultTextField(
                  hintText: localization.enter_task_description,
                  controller: descriptionController,
                ),
                SizedBox(height: 40),
                Text(
                  localization.selected_date,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                InkWell(
                  child: Text(
                    "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isDark ? Colors.white : Colors.black,
                    ),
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
                CusttomElevatedButtton(
                  label: localization.add,
                  onPressed: onPressed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void addTask(TaskModel task) {
    final userId = Provider.of<UserProvider>(
      context,
      listen: false,
    ).preferences.getString("userId");
    FireBaseFunctions.addTaskToFirebase(task, userId!)
        .then((value) {
          Provider.of<TasksProvider>(context, listen: false).loadTasks(userId);
          Fluttertoast.showToast(
            msg: AppLocalizations.of(context)!.taskaddedsuccessfully,
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 5,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        })
        .catchError((_) {
          Fluttertoast.showToast(
            msg: AppLocalizations.of(context)!.somethingwentwrong,
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 5,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        });
  }

  void onPressed() {
    if (formKey.currentState!.validate()) {
      addTask(
        TaskModel(
          taskTitle: titleController.text.trim(),
          taskDescription: descriptionController.text.trim(),
          dateTime: selectedDate,
        ),
      );

      Navigator.pop(context);
    }
  }
}
