
import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Controller/auth_controller.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/Screens/update_profile_screen.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
class AppbarWidget extends StatefulWidget implements PreferredSizeWidget {
   AppbarWidget({
    super.key,
  });

  @override
  State<AppbarWidget> createState() => _AppbarWidgetState();

   @override
   // TODO: implement preferredSize
   Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _AppbarWidgetState extends State<AppbarWidget> {
  List< dynamic> _pprofileDetails=[];
  Map<String, dynamic> _profileDetails={};
  var firstname;
  Map<String, dynamic> profile={};


  Future<void> _profiledetails()async {
    final ApiResponse response= await ApiCaller.getRequest(url: ApiUrls.profiledetails);
    if(response.isSucces){
      final decodedata= response.responsdata as Map<String, dynamic>;
      final List listData = decodedata['data'];
      profile = listData[0];
      firstname=profile['firstName'];
      setState(() {
      });


    }
  }
  @override
  void initState() {
    // TODO: implement initState
    print('Firstname');
    setState(() {
      _profiledetails();

    });
    super.initState();
  }
  Future<void> _refreshpage() async{
    initState();
    Future.delayed(Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: InkWell(
        onTap:  () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProfileScreen( refreshparent: _refreshpage ,),));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children:[
            Row(
          children: [
            CircleAvatar(),
            SizedBox(width: 8,),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${profile['firstName']} ${profile['lastName']}",
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(color: Colors.white)
                ),
                Text('${profile['email']}',
                    style: Theme
                        .of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.white)
                )
              ],),
          ],),
          Row(
            children: [
              IconButton(onPressed: (){
                _logout();
                }, icon: Icon(Icons.logout))
            ],
          )
          ]
        ),
      ),

      backgroundColor: Colors.green,

    );





  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
  Future<void> _logout()async {
    showDialog(context: context, builder: (context) {
      return AlertDialog(
       title: Text("Alert"),
        actions: [
          Text('Are you sure you want to log out?',
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text("No")),
            TextButton(onPressed: (){
              AuthController.clearUserData();
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login(), ), (route) => false);

            }, child: Text("Yes")),

          ],)
        ],
      );
    },);

  }
}