import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/TaskCard.dart';
import 'package:task_manager/UI/Widgets/appbar_widget.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';

class CompletedTask extends StatefulWidget {
  const CompletedTask({super.key});

  @override
  State<CompletedTask> createState() => _CompletedTaskState();
}

class _CompletedTaskState extends State<CompletedTask> {
  List<dynamic> _completedTaskList=[];
  
  Future<void> _getAllCompletedTask()async {
    ApiResponse response= await ApiCaller.getRequest(url: ApiUrls.completedtasklist);
    final decoddeddata= response.responsdata as Map<String, dynamic>;
    _completedTaskList=decoddeddata['data'] as List<dynamic>;
    setState(() {
    });
    
  }
  @override
  void initState() {
    // TODO: implement initState
    _getAllCompletedTask();
    setState(() {
    });
    super.initState();
  }

  Future<void> _refreshPage()async {
     Future.delayed(Duration(seconds: 2));
    initState();
  }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: RefreshIndicator(
        onRefresh: (){
          return _refreshPage();
        },
        child: BackgroundDesign(child: Column(

          children: [
            Expanded(
              child: ListView.separated(itemBuilder: (context, index) {

                return TaskCard(status: 'Completed', statuscolor: Colors.green, count: index, tasklist: _completedTaskList, refreshparent: _refreshPage,);
              }, separatorBuilder: (context, index) {
                return SizedBox(height: 15,);
              }, itemCount: _completedTaskList.length),
            )

          ],

        ) ),
      ),

    );
  }
}
