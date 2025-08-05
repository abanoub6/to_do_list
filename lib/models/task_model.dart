class TaskModel {
  String taskTitle;
  String taskDescription;
  DateTime dateTime;
  bool isDone;

  TaskModel({
    required this.taskTitle,
    required this.taskDescription,
    required this.dateTime,
    this.isDone = false,
  });
}
