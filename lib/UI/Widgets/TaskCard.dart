import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Screens/Task_Screens/add_task.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key, required this.status, required this.statuscolor, required this.count, required this.tasklist, required this.refreshparent,
  });


  final VoidCallback refreshparent;

  final int count;
  final List tasklist;
  final String status;
  final Color statuscolor;

  @override
  State<TaskCard> createState() => _TaskCardState();
}



class _TaskCardState extends State<TaskCard> {
  Future<void> _changeTaskStatus(String status , String taskId)async {
    ApiResponse response=await ApiCaller.getRequest(url: '${ApiUrls.updatestatus}/$taskId/$status');
    if(response.isSucces){

      widget.refreshparent();

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response.toString())));
      Navigator.pop(context, true);

    }

  }
  @override
  Widget build(BuildContext context) {
    Future<void> alertdialouge()async {
      showDialog(context: context, builder: (context) {
        return AlertDialog(
         title: Text("Select Task status where you want to change."),
          actions: [
            Column(
              children: [
                InkWell(
                   onTap: () {
                     _changeTaskStatus('New', widget.tasklist[widget.count]['_id']);
                     
                   },

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text("New"),
                   ?widget.tasklist[widget.count]['status']=='New' ? Icon(Icons.done_all) : null

                  ],),
                ),
                SizedBox(height: 15,),
                InkWell(
                  onTap: () {
                    _changeTaskStatus('Completed', widget.tasklist[widget.count]['_id']);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text("Completed"),
                    ?widget.tasklist[widget.count]['status']=='Completed' ? Icon(Icons.done_all) : null

                  ],),
                ),
                SizedBox(height: 15,),
                InkWell(
                  onTap: () {
                    _changeTaskStatus('Cancelled', widget.tasklist[widget.count]['_id']);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Cancelled"),
                      ?widget.tasklist[widget.count]['status']=='Cancelled' ? Icon(Icons.done_all) : null

                    ],),
                ),
                SizedBox(height: 15,),

                InkWell(
                  onTap: () {
                    _changeTaskStatus('Progress', widget.tasklist[widget.count]['_id']);

                  },

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Progress"),
                      ?widget.tasklist[widget.count]['status']=='Progress' ? Icon(Icons.done_all) : null

                    ],),
                ),
                SizedBox(height: 15,),


              ],
            )
          ],
        );
      },);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Card(
        color: Colors.grey.shade200,
        child: ListTile(
          title: Text('${widget.tasklist[widget.count]['title']} ',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 25),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.tasklist[widget.count]['description']),
              Text('${widget.tasklist[widget.count]['createdDate']}'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Chip(label: Text('${widget.tasklist[widget.count]['status']}'),
                    padding: EdgeInsets.only(left: 15, right: 15),
                    backgroundColor: widget.statuscolor,
                    labelStyle: TextStyle(color: Colors.white),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),

                  ),
                  SizedBox(
                    child: Row(
                      children: [
                        IconButton(onPressed: (){
                          alertdialouge();
                        }, icon: Icon(Icons.edit_note_rounded, color: Colors.green,)),
                        IconButton(onPressed: (){}, icon: Icon(Icons.delete, color: Colors.red,))
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}