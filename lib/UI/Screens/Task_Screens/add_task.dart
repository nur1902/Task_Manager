import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:task_manager/Data/Models/taskStatusCount.dart';
import 'package:task_manager/Data/Models/user_model.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Screens/Task_Screens/add_task.dart';
import 'package:task_manager/UI/Screens/Task_Screens/adding_task_screen.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/appbar_widget.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';
import 'package:task_manager/UI/Widgets/task_count_byStatus.dart';
import 'package:task_manager/UI/Widgets/TaskCard.dart';




class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}



class _AddTaskState extends State<AddTask> {

bool _getTaskStatusCountProgress=false;
bool _getNewTaskCountProgress=false;
List<dynamic> _taskStatusCountList=[];
List<dynamic> _newTaskList=[];

Future<void> _getAllNewTaskList() async{
  ApiResponse response=await ApiCaller.getRequest(url: ApiUrls.newtasklist);
  if(response.isSucces){
    final decodedata= response.responsdata as Map<String, dynamic>;
    _newTaskList=decodedata['data'] as List;

  } else{
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response.error.toString()), backgroundColor: Colors.red,));



  }

}

Future<void> _getAllTaskCount() async {
  _getTaskStatusCountProgress=true;
  setState(() {
  });
  final ApiResponse response=await ApiCaller.getRequest(url: ApiUrls.taskStatusCount);
  List<TaskstatuscountModel> list=[];
  if(response.isSucces){
    final decodedata= response.responsdata as Map<String, dynamic>;
    _taskStatusCountList=decodedata['data'] as List<dynamic>;



    // for(Map<String,dynamic> jsonData in response.responsdata['data']){
    //   list.add(TaskstatuscountModel.formJson(jsonData));
    //   _taskStatusCountList=list;
    //
    // }


  }


  setState(() {

  });

}
@override
  void initState() {
    // TODO: implement initState
    _getAllTaskCount();
  _getAllNewTaskList();

  setState(() {

  });

    super.initState();
  }

Future<void> _refreshPage() async {
  await Future.delayed(Duration(seconds: 2)); // simulate reload
  initState();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: RefreshIndicator(
        onRefresh: () { return _refreshPage();},
        child: BackgroundDesign(
          child: Column(
            children: [
              SizedBox(
                height: 90,
        
                child: ListView.builder(
                  itemCount: _taskStatusCountList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder:(context, index) {
                    return task_count_byStatus( count: _taskStatusCountList[index]['sum'], title: _taskStatusCountList[index]['_id'], );
        
                }, ),
              ),
        
               Expanded(
                  child: ListView.separated(itemBuilder: (context, index) {
                    return TaskCard(status: 'New', statuscolor: Colors.blue, count: index, tasklist: _newTaskList, refreshparent: _refreshPage,);
        
                  }, separatorBuilder: (context, index) {
                    return SizedBox(height: 10,);
        
                  }, itemCount:_newTaskList.length ),
                ),
        
        
            ],
          ),
        ),
      ),
      floatingActionButton:  FloatingActionButton(onPressed:(){
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddingTaskScreen(),));
      }, child: Icon(Icons.add), ),
    );
  }
}




