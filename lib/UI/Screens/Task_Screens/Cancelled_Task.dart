import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/TaskCard.dart';
import 'package:task_manager/UI/Widgets/appbar_widget.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';

class CancelledTask extends StatefulWidget {
  const CancelledTask({super.key});

  @override
  State<CancelledTask> createState() => _CancelledTaskState();
}

class _CancelledTaskState extends State<CancelledTask> {

  List<dynamic> _cancelledTaskList=[];

  Future<void> _getAllCancelledTask()async {
    ApiResponse response=await ApiCaller.getRequest(url: ApiUrls.cancelledtasklist);
    if(response.isSucces){
      final decodedata=response.responsdata as Map<String, dynamic>;
      _cancelledTaskList=decodedata['data'] as List<dynamic>;
      setState(() {
      });
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    _getAllCancelledTask();
    super.initState();
  }
  Future<void> _refreshPage()async {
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
            Expanded(
              child: ListView.separated(itemBuilder: (context, index) {

                return TaskCard(status: 'Cancelled', statuscolor: Colors.red, count: index, tasklist: _cancelledTaskList, refreshparent: _refreshPage,);
              }, separatorBuilder: (context, index) {
                return SizedBox(height: 15,);
              }, itemCount: _cancelledTaskList.length),
            )
          ],
        )),
      ),
    );
  }
}
