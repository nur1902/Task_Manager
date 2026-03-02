import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';
import 'package:task_manager/UI/Widgets/photo_picker.dart';
class UpdateProfileScreen extends StatefulWidget {


  const UpdateProfileScreen({super.key, required this.refreshparent, });

  final VoidCallback refreshparent;


  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final ImagePicker picker = ImagePicker();
  XFile ? selectedimage;

  Future<void> _pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedimage = image;
      });
    }
  }
  TextEditingController _emailcontroller=TextEditingController();
  TextEditingController _firstnamecontroller=TextEditingController();
  TextEditingController _lastnamecontroller=TextEditingController();
  TextEditingController _passwordcontroller=TextEditingController();
  TextEditingController _mobilecontroller=TextEditingController();
  final GlobalKey<FormState> _formkey=GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: BackgroundDesign(child:SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Form(
            key: _formkey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
              
                children: [
                  Text("Update Profile",
                      style: TextTheme.of(context).titleLarge),
                  SizedBox(height: 20,),
              
              
                 PhotoPicker(onTap: _pickImage, selectedimage: selectedimage ,),
              
              
                  TextFormField(
                    controller: _emailcontroller,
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
                      decoration: InputDecoration(hintText: 'Email')),
                  SizedBox(height: 15,),
                  TextFormField(
                    validator: (String ? value) {
                      if(value == null || value.isEmpty){
                        return 'please enter your First name';
                      }
              
                      if(value.trim().length < 2){
                        return 'First name must be at least 2 cha';
                      }
              
                      return null;
                    },
              
                    controller: _firstnamecontroller,
              
                      decoration: InputDecoration(hintText: 'First Name')),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller: _lastnamecontroller,
                      validator: (String ? value) {
                        if(value == null || value.isEmpty){
                          return 'please enter your last name';
                        }
              
                        if(value.trim().length < 2){
                          return 'last name must be at least 2 cha';
                        }
              
                        return null;
                      },
              
                      decoration: InputDecoration(hintText: 'Last Name')),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller: _mobilecontroller,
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
                      decoration: InputDecoration(hintText: 'Mobile')),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller: _passwordcontroller,
                      validator: (String ? value){
                        if(value == null || value.isEmpty){
                          return 'please enter your password';
                        }
              
                        if(value.length <= 6){
                          return 'Enter password more than 6';
                        }
              
                        return null;
                      },
                      decoration: InputDecoration(hintText: 'Password')),
                  SizedBox(width: double.infinity, child: FilledButton(onPressed: (){
                    if(_formkey.currentState!.validate()){
                    _updateprofile(_emailcontroller.text, _firstnamecontroller.text, _lastnamecontroller.text, _mobilecontroller.text, _passwordcontroller.text);
                    }
                  }, child: Icon(Icons.arrow_circle_right_outlined,size: 35,)))
              
                ],
              ),
            ),
          ),
        ),
      )),

    );
  }

  Future<void> _updateprofile(String email, String firstname, String lastname, String mobile, String password)async {
    Map<String, dynamic> body={
      "email":_emailcontroller.text,
      "firstName": _firstnamecontroller.text,
      "lastName":_lastnamecontroller.text,
      "mobile":_mobilecontroller.text,
      "password":_passwordcontroller.text
    };
    ApiResponse response=await ApiCaller.postRequest(url: ApiUrls.updateprofile, body: body);
    if(response.isSucces){
      widget.refreshparent();
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile updated Successfully'),backgroundColor: Colors.green,));
      _clearfields();
    }
    else{
      final decoddata=response.responsdata as Map<String, dynamic>;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(decoddata['data']),backgroundColor: Colors.red,));
    }



  }
  Future<void> _clearfields()async{
    _emailcontroller.clear();
    _firstnamecontroller.clear();
    _lastnamecontroller.clear();
    _passwordcontroller.clear();
    _mobilecontroller.clear();

  }
}

