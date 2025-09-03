import 'package:abanoub/models/task_model.dart';
import 'package:abanoub/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FireBaseFunctions {
  static CollectionReference<UserModel> getUserCollection() {
    return FirebaseFirestore.instance
        .collection("users")
        .withConverter<UserModel>(
          fromFirestore:
              (DocumentSnapshot<Map<String, dynamic>> documentSnapshot, _) =>
                  UserModel.fromJson(documentSnapshot.data()!),
          toFirestore: (UserModel userModel, _) => userModel.toJson(),
        );
  }

  static CollectionReference<TaskModel> getTasksCollection(String userId) {
    return getUserCollection()
        .doc(userId)
        .collection("tasks")
        .withConverter<TaskModel>(
          fromFirestore:
              (DocumentSnapshot<Map<String, dynamic>> documentSnapshot, _) =>
                  TaskModel.fromJson(documentSnapshot.data()!),
          toFirestore: (TaskModel taskModel, _) => taskModel.toJson(),
        );
  }

  static Future<void> addTaskToFirebase(TaskModel task, String userId) async {
    CollectionReference<TaskModel> taskCollection = getTasksCollection(userId);

    ///   عملت doc فاضي الاول عشان ي generate auto id  اخده استخدمه فال task model
    ///   عشان لم اعوز امسك ال id بتاع ال doc اللي محطوط فيه ال task اعرف اجيبه
    DocumentReference<TaskModel> docRef = taskCollection.doc();
    task.id = docRef.id;
    return docRef.set(task);
  }

  static Future<List<TaskModel>> getAllTasksFromFirebase(String userId) async {
    CollectionReference<TaskModel> taskCollection = getTasksCollection(userId);
    QuerySnapshot<TaskModel> querySnapshot = await taskCollection.get();
    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  static Future<void> deleteTaskFromFirebase(
    String taskId,
    String userId,
  ) async {
    CollectionReference<TaskModel> taskCollection = getTasksCollection(userId);
    return taskCollection.doc(taskId).delete();
  }

  static Future<void> editIsDone(String userId, TaskModel task) async {
    return getTasksCollection(
      userId,
    ).doc(task.id).update({"isDone": task.isDone});
  }

  static Future<void> editTask(String userId, TaskModel task) async {
    return getTasksCollection(userId).doc(task.id).update(task.toJson());
  }

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    final user = UserModel(
      name: name,
      email: email,
      id: userCredential.user!.uid,
    );
    final userCollection = getUserCollection();
    await userCollection.doc(user.id).set(user);
    return user;
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    final userCollection = getUserCollection();
    final docSnapShoot =
        await userCollection.doc(userCredential.user!.uid).get();
    return docSnapShoot.data()!;
  }

  static Future<void> logout() async => await FirebaseAuth.instance.signOut();
}
