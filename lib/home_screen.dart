import 'package:abanoub/taps/settings/settings.dart';
import 'package:abanoub/taps/tasks/tasks.dart';
import 'package:abanoub/taps/tasks/task_buttom_sheet.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home screen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> taps = [Tasks(), Settings()];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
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
        padding:
            EdgeInsets
                .zero, //  In Material 3 the padding will default to `EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0)`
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
