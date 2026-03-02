import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/TaskCard.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';

class ProgressedTasks extends StatefulWidget {
  const ProgressedTasks({super.key});

  @override
  State<ProgressedTasks> createState() => _ProgressedTasksState();
}

class _ProgressedTasksState extends State<ProgressedTasks> {

  List<dynamic> _progresstasklist=[];

  Future<void> _getallprogresstask() async {
    ApiResponse response=await ApiCaller.getRequest(url: ApiUrls.progresstasklist);
    if(response.isSucces){
      final decodeddata=response.responsdata as Map<String, dynamic>;
      _progresstasklist=decodeddata['data'] as List<dynamic>;
      setState(() {
      });
    }

  }
  @override
  void initState() {
    // TODO: implement initState
    _getallprogresstask();
    super.initState();
  }
  Future<void> _refreshPage() async{
    Future.delayed(Duration(seconds: 2));
    initState();
  }
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        return _refreshPage();
      },
      child: Scaffold(
        body: BackgroundDesign(child: Column(
          children: [
            Expanded(child: ListView.separated(itemBuilder: (context, index) {


              return TaskCard(status: 'Progress', statuscolor: Colors.purpleAccent, count: index, tasklist: _progresstasklist, refreshparent: _refreshPage,);
            }, separatorBuilder: (context, index) {
              return SizedBox(height: 14,);
            }, itemCount: _progresstasklist.length))
          ],
        )),
      ),
    );
  }
}
