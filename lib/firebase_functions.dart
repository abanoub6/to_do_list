import 'dart:ffi';

import 'package:abanoub/models/task_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FireBaseFunctions {
  static CollectionReference<TaskModel> getTasksCollection() =>
      FirebaseFirestore.instance
          .collection("tasks")
          .withConverter<TaskModel>(
            fromFirestore:
                (DocumentSnapshot<Map<String, dynamic>> documentSnapshot, _) =>
                    TaskModel.fromJson(documentSnapshot.data()!),
            toFirestore: (TaskModel taskModel, _) => taskModel.toJson(),
          );

  static Future<void> addTaskToFirebase(TaskModel task) async {
    CollectionReference<TaskModel> taskCollection = getTasksCollection();
    //   عملت doc فاضي الاول عشان ي generate auto id  اخده استخدمه فال task model
    //   عشان لم اعوز امسك ال id بتاع ال doc اللي محطوط فيه ال task اعرف اجيبه
    DocumentReference<TaskModel> docref = taskCollection.doc();
    task.id = docref.id;
    return docref.set(task);
  }

  static Future<List<TaskModel>> getAllTasksFromFirebase() async {
    CollectionReference<TaskModel> taskCollection = getTasksCollection();
    QuerySnapshot<TaskModel> querySnapshot = await taskCollection.get();
    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  static Future<void> deleteTaskFromFirebase(String id) async {
    CollectionReference<TaskModel> taskCollection = getTasksCollection();
    return taskCollection.doc(id).delete();
  }
}
