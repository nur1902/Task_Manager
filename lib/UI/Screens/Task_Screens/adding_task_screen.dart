import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/appbar_widget.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';

import '../main_nav_bar.dart';
class AddingTaskScreen extends StatefulWidget {
   AddingTaskScreen({super.key});

  @override
  State<AddingTaskScreen> createState() => _AddingTaskScreenState();
}
TextEditingController _subjectcontroller=TextEditingController();
TextEditingController _descriptioncontroller=TextEditingController();
final GlobalKey<FormState> _formkey= GlobalKey<FormState>();

class _AddingTaskScreenState extends State<AddingTaskScreen> {
  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      appBar: AppbarWidget(),
      body: BackgroundDesign(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(

                children: [
                  SizedBox(height: 200,),
                  Center(child: Text('Add New Task', style: Theme.of(context).textTheme. titleLarge )),
                  TextFormField(
                    controller: _subjectcontroller,
                    validator: (String ? value) {
                      if(value == null || value.isEmpty){
                        return 'please enter task Subject';
                      }
                      return null;
                    },
                    maxLines: 2,
                    decoration: InputDecoration(
                    hint: Text("Subject",
                    style: TextStyle(color: Colors.grey, fontSize: 25),
                    ),
                     fillColor: Colors.white
                    ),

                  ),
                  SizedBox(height: 20,),
                  TextFormField(
                    controller: _descriptioncontroller,
                    validator: (String ? value) {
                      if(value == null || value.isEmpty){
                        return 'please enter Task Description.';
                      }


                      return null;
                    },
                    maxLines: 6,
                    decoration: InputDecoration(
                        hint: Text('Description',
                          style: TextStyle(color: Colors.grey, fontSize: 25),
                        ),
                        fillColor: Colors.white
                    ),

                  ),
                  SizedBox(height: 20,),
                  Container(
                      width: double.infinity,

                      decoration: BoxDecoration(color: Colors.green,
                      borderRadius: BorderRadius.circular(12)
                      ),
                      child: IconButton(onPressed: (){
                        if(_formkey.currentState!.validate() ?? false){
                          addNewTask();
                        }
                      }, icon: Icon(Icons.arrow_circle_right_outlined, color: Colors.white, size: 35,)),


                  )


                ],
              ),
            ),
          ),
        ),
      ),

    );
  }

 bool _addtaskprogress=false;

  Future<void> addNewTask()async {

    _addtaskprogress = true;
    setState(() {
    });
    Map<String, dynamic> requestbody={
      "title": _subjectcontroller.text,
      "description": _descriptioncontroller.text,
      "status": "New",

    };

    final ApiResponse response= await ApiCaller.postRequest(url: ApiUrls.createTask, body: requestbody);
    _addtaskprogress=false;
    setState(() {
    });
    if(response.isSucces){
      _clearfields();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Task Created successfully!"),
        duration: Duration(seconds: 3), backgroundColor: Colors.green,
      ));
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainNavBar(),));

    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response.responsdata['data']), backgroundColor: Colors.red,));

    }



  }

  _clearfields(){
    _subjectcontroller.clear();
    _descriptioncontroller.clear();
  }


}
