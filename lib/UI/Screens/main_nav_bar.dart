import 'package:flutter/material.dart';
import 'package:task_manager/UI/Screens/Task_Screens/Cancelled_Task.dart';
import 'package:task_manager/UI/Screens/Task_Screens/Progressed_tasks.dart';
import 'package:task_manager/UI/Screens/Task_Screens/add_task.dart';
import 'package:task_manager/UI/Screens/Task_Screens/completed_task.dart';
import 'package:task_manager/UI/Widgets/appbar_widget.dart';


class MainNavBar extends StatefulWidget {
  const MainNavBar({super.key});

  @override
  State<MainNavBar> createState() => _MainNavBarState();
}

class _MainNavBarState extends State<MainNavBar> {
  int _selectedIndex=0;
  List<Widget> Screens=[
    AddTask(),
    CompletedTask(),
    ProgressedTasks(),
    CancelledTask(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(),

      body: Screens[_selectedIndex],

      bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected:(int index){
            _selectedIndex=index;
            setState(() {

            });

          },
        destinations: [
        NavigationDestination(icon: Icon(Icons.add_task), label: "New Task"),
        NavigationDestination(icon: Icon(Icons.done_all), label: "Completed"),
        NavigationDestination(icon: Icon(Icons.refresh), label: "Progress"),
        NavigationDestination(icon: Icon(Icons.cancel_outlined), label: "Cancelled"),



      ]),

    );
  }
}

