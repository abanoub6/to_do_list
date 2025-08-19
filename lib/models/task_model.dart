import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  String id;
  String taskTitle;
  String taskDescription;
  DateTime dateTime;
  bool isDone;

  TaskModel({
    this.id = "",
    required this.taskTitle,
    required this.taskDescription,
    required this.dateTime,
    this.isDone = false,
  });

  TaskModel.fromJson(Map<String, dynamic> json)
    : this(
        taskTitle: json["title"],
        taskDescription: json["taskDescription"],
        dateTime: (json["dateTime"] as Timestamp).toDate(),
        isDone: json["isDone"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
    "title": taskTitle,
    "taskDescription": taskDescription,
    "dateTime": Timestamp.fromDate(dateTime),
    "isDone": isDone,
    "id": id,
  };
}
