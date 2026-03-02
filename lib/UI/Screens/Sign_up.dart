import 'package:flutter/material.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/Screens/main_nav_bar.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _emailcontroller=TextEditingController();
  final TextEditingController _firstnamecontroller=TextEditingController();
  final TextEditingController _lastnamecontroller=TextEditingController();
  final TextEditingController _mobilecontroller=TextEditingController();
  final TextEditingController _passwordcontroller=TextEditingController();
  final GlobalKey<FormState> _formkey=GlobalKey<FormState>();

  bool _signupinProgress=true;
   _cleartextField(){
    _emailcontroller.clear();
    _firstnamecontroller.clear();
    _lastnamecontroller.clear();
    _mobilecontroller.clear();
    _passwordcontroller.clear();
}

  Future<void> _signUp()async {
    Map<String,dynamic>requestbody={
      "email":_emailcontroller.text,
      "firstName":_firstnamecontroller.text,
      "lastName":_lastnamecontroller.text,
      "mobile":_mobilecontroller.text,
      "password":_passwordcontroller.text

    };
    final ApiResponse response= await ApiCaller.postRequest(url: ApiUrls.regurl, body: requestbody);
    if(response.isSucces){
      setState(() {
        _signupinProgress=false;


      });
      _cleartextField();

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login(), ));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Profile Created successfully!"),
        duration: Duration(seconds: 5), backgroundColor: Colors.green,
      ));



    } else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response.responsdata['data']), backgroundColor: Colors.red,));

    }


  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: BackgroundDesign(child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              Form(
                key: _formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text("Join with us",
                        style: TextTheme.of(context).titleLarge),
                    TextFormField(
                      validator: (String ? value) {
                        if(value == null || value.isEmpty){
                          return 'please enter your email';
                        }

                        final emailRegExp = RegExp(  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                        if(!emailRegExp.hasMatch(value)){
                          return 'Please enter valid email';
                        }

                        return null;
                      },
                        controller: _emailcontroller,
                        decoration: InputDecoration(hintText: 'Email')),
                    SizedBox(height: 15,),
                    TextFormField(
                        validator: (String ? value){
                          if(value == null || value.isEmpty){
                            return 'please enter your First name';
                          }

                          if(value.trim().length < 2){
                            return 'last name must be at least 2 cha';
                          }

                          return null;
                        },
                        controller: _firstnamecontroller,
                        decoration: InputDecoration(hintText: 'First Name')),
                    SizedBox(height: 15,),
                    TextFormField(
                        validator: (String ? value){
                          if(value == null || value.isEmpty){
                            return 'please enter your last name';
                          }

                          if(value.trim().length < 2){
                            return 'last name must be at least 2 cha';
                          }

                          return null;
                        },
                        controller: _lastnamecontroller,
                        decoration: InputDecoration(hintText: 'Last Name')),
                    SizedBox(height: 15,),
                    TextFormField(
                        keyboardType: TextInputType.phone,
                        validator: (String ? value){
                          if(value == null || value.isEmpty){
                            return 'please enter your mobile number';
                          }

                          if(value.trim().length != 11){
                            return 'Enter valid phone number';
                          }

                          return null;
                        },
                        controller: _mobilecontroller,
                        decoration: InputDecoration(hintText: 'Mobile')),
                    SizedBox(height: 15,),
                    TextFormField(
                      obscureText: true,
                        validator: (String ? value){
                          if(value == null || value.isEmpty){
                            return 'please enter your password';
                          }

                          if(value.length <= 6){
                            return 'Enter password more than 6';
                          }

                          return null;
                        },
                        controller: _passwordcontroller,
                        decoration: InputDecoration(hintText: 'Password')),
                    SizedBox(width: double.infinity,
                        child: Visibility(
                          visible: _signupinProgress,
                      replacement: CircularProgressIndicator(backgroundColor: null,),
                      child: FilledButton(onPressed: (){
                       if(_formkey.currentState!.validate()) {
                         _signUp();
                       }
                      }, child: Icon(Icons.arrow_circle_right,size: 35,)),
                    )),

                  ],
                ),
              ),

              
            ],
          ),
        ),
      )),

    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _emailcontroller.dispose();
    _firstnamecontroller.dispose();
    _lastnamecontroller.dispose();
    _mobilecontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

}

