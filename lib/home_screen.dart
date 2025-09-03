import 'package:abanoub/taps/settings/settings.dart';
import 'package:abanoub/taps/tasks/tasks.dart';
import 'package:abanoub/taps/tasks/task_buttom_sheet.dart';
import 'package:abanoub/tasks_provider.dart';
import 'package:abanoub/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home screen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> taps = [Tasks(), Settings()];
  int currentIndex = 0;
  bool shouldGetTasks = true;

  @override
  Widget build(BuildContext context) {
    final userId = Provider.of<UserProvider>(
      context,
    ).preferences.getString("userId");

    if (shouldGetTasks && userId != null) {
      Provider.of<TasksProvider>(context, listen: false).loadTasks(userId);
      shouldGetTasks = false;
    }

    return Scaffold(
      extendBody: true,
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            //بتسمحلي اني اتحكم فمكان ال bottom sheet
            isScrollControlled: true,
            context: context,
            builder: (context) {
              return TaskButtomSheet();
            },
          );
        },
        child: Icon(Icons.add),
      ),
      body: taps[currentIndex],

      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        //  In Material 3 the padding will default to `EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0)`
        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.list_outlined, size: 33),
              label: "tasks",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined, size: 33),
              label: "settings",
            ),
          ],
        ),
      ),
    );
  }
}
