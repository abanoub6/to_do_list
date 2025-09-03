import 'package:abanoub/Data/providers/tasks_provider.dart';
import 'package:abanoub/Data/providers/user_provider.dart';
import 'package:abanoub/widgets/custtom_elevated_buttton.dart';
import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../Data/models/task_model.dart';
import '../../core/app_theme.dart';
import '../../core/firebase_functions.dart';

class TaskDetails extends StatefulWidget {
  static const String routeName = "task details";

  const TaskDetails({super.key});

  @override
  State<TaskDetails> createState() => _TaskDetailsState();
}

class _TaskDetailsState extends State<TaskDetails> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TaskModel? arg;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  /// اول حاجه بتتنفذ بعد ما ال initial state يكون معاها context
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (arg == null) {
      arg = ModalRoute.of(context)!.settings.arguments as TaskModel;
      titleController.text = arg!.taskTitle;
      descriptionController.text = arg!.taskDescription!;
      selectedDate = arg!.dateTime;
    }
  }

  bool get isChanged {
    if (arg == null) return false;
    return titleController.text != arg!.taskTitle ||
        descriptionController.text != (arg!.taskDescription ?? "") ||
        selectedDate != arg!.dateTime;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenSize = MediaQuery.of(context).size;
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: screenSize.height * .2,
                width: double.infinity,
                color: Theme.of(context).primaryColor,
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 20,
                  top: screenSize.height * 0.05,
                ),
                child: Text(
                  localization.todolist,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: AppTheme.white,
                    fontSize: 30,
                  ),
                ),
              ),
              PopScope(
                canPop: false,
                onPopInvoked: (didPop) async {
                  if (didPop) return;

                  if (!isChanged) {
                    Navigator.pop(context);
                  } else {
                    final shouldLeave = await showDialog<bool>(
                      context: context,
                      builder:
                          (context) => AlertDialog(
                            title: Text(localization.unsaved_changes),
                            content: Text(
                              localization.do_you_want_to_discard_changes,
                            ),
                            actions: [
                              TextButton(
                                onPressed:
                                    () => Navigator.of(
                                      context,
                                    ).pop(false), // Cancel
                                child: Text(localization.cancel),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pop(true); // Discard changes
                                },
                                child: Text(localization.discard),
                              ),
                            ],
                          ),
                    );

                    if (shouldLeave == true && mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
                child: Container(
                  height: screenSize.height * 0.6,
                  padding: const EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(
                    vertical: screenSize.height * .1,
                    horizontal: 20,
                  ),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 10,
                    color: Theme.of(context).cardColor,
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              localization.task_details,
                              style: Theme.of(
                                context,
                              ).textTheme.titleMedium?.copyWith(
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                            DefaultTextField(
                              isFilled: false,
                              hintText: localization.enter_task_title,
                              controller: titleController,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return localization.field_required;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 40),
                            DefaultTextField(
                              isFilled: false,
                              hintText: localization.enter_task_description,
                              controller: descriptionController,
                            ),
                            const SizedBox(height: 40),
                            Text(
                              localization.selected_date,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            InkWell(
                              child: Text(
                                "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                                style: Theme.of(
                                  context,
                                ).textTheme.titleMedium?.copyWith(
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              onTap: () async {
                                final DateTime? date = await showDatePicker(
                                  context: context,
                                  initialDate:
                                      selectedDate.isBefore(DateTime.now())
                                          ? DateTime.now()
                                          : selectedDate,
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime.now().add(
                                    const Duration(days: 30),
                                  ),
                                  initialEntryMode:
                                      DatePickerEntryMode.calendarOnly,
                                );
                                if (date != null) {
                                  setState(() => selectedDate = date);
                                }
                              },
                            ),
                            SizedBox(height: screenSize.height * 0.1),
                            CusttomElevatedButtton(
                              label: localization.save_changes,
                              onPressed: () async {
                                editTask(context: context);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> editTask({required BuildContext context}) {
    final userId = Provider.of<UserProvider>(
      context,
      listen: false,
    ).preferences.getString("userId");
    if (formKey.currentState!.validate() && arg != null) {
      final updatedTask = TaskModel(
        id: arg!.id,
        taskTitle: titleController.text,
        taskDescription: descriptionController.text,
        dateTime: selectedDate,
        isDone: arg!.isDone,
      );

      return FireBaseFunctions.editTask(userId!, updatedTask)
          .then((_) {
            Provider.of<TasksProvider>(
              context,
              listen: false,
            ).loadTasks(userId);
            if (mounted) Navigator.pop(context);
          })
          .catchError((error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppLocalizations.of(context)!.somethingwentwrong),
                backgroundColor: Colors.red,
              ),
            );
          });
    }
    return Future.value(); // لو الشرط مش اتحقق
  }
}
