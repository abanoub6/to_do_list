import 'package:flutter/material.dart';

import '../../core/firebase_functions.dart';

import '../models/task_model.dart';

class TasksProvider with ChangeNotifier {
  List<TaskModel> tasks = [];
  DateTime selectedDate = DateTime.now();
  late bool isLoading = false;
  Future<void> loadTasks(String userId) async {
    isLoading = true;
    List<TaskModel> allTasksBeforeFiltering =
        await FireBaseFunctions.getAllTasksFromFirebase(userId);
    tasks =
        allTasksBeforeFiltering
            .where(
              (task) =>
                  task.dateTime.day == selectedDate.day &&
                  task.dateTime.month == selectedDate.month &&
                  task.dateTime.year == selectedDate.year,
            )
            .toList();
    isLoading = false;
    notifyListeners();
  }

  void changeSelectedDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }
}
