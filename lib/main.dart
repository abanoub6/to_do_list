import 'package:abanoub/app_theme.dart';
import 'package:abanoub/auth/login_page.dart';
import 'package:abanoub/auth/register.dart';
import 'package:abanoub/home_screen.dart';
import 'package:abanoub/tasks_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  //  dis connect the internet from the firebase so we work locally
  await FirebaseFirestore.instance.disableNetwork();
  // كده عملت unlimited للي اقدر اخزنه local
  FirebaseFirestore.instance.settings = Settings(
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );
  runApp(
    ChangeNotifierProvider(
      // هنا خليته ينادي ال load tasks فنفس الوقت اللي هي build فيه ال provider
      create: (BuildContext context) => TasksProvider()..loadTasks(),
      child: ToDoList(),
    ),
  );
}

class ToDoList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        LoginPage.routeName: (context) => LoginPage(),
        Register.routeName: (context) => Register(),
      },
      initialRoute: Register.routeName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
    );
  }
}
