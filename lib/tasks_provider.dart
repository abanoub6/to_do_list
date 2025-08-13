import 'dart:ffi';

import 'package:flutter/material.dart';

import 'firebase_functions.dart';
import 'models/task_model.dart';

class TasksProvider with ChangeNotifier {
  List<TaskModel> tasks = [];
  DateTime selectedDate = DateTime.now();
  late bool isLoading;
  Future<void> loadTasks() async {
    isLoading = true;
    List<TaskModel> allTasksBeforeFiltering =
        await FireBaseFunctions.getAllTasksFromFirebase();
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
