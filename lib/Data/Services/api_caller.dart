import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/UI/Controller/auth_controller.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/app.dart';

class ApiCaller{
  static final Logger _logger=Logger();
  static Future<ApiResponse> getRequest({required String url}) async {

    try{

      Uri uri=Uri.parse(url);
      _logRequest(url);
      SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
      Response response=await get(uri, headers: {

        'token': ?sharedPreferences.getString('token'),
      });
      _logResponse(url, response);
      final  int statuscode=response.statusCode;
      final decodeddata=jsonDecode(response.body);

      if(statuscode==200){
        return ApiResponse(responsecode: statuscode, responsdata: decodeddata, isSucces: true);
      }
      else if(statuscode==401) {
        await _moveToLogin();
        return ApiResponse(responsecode: -1, responsdata: null, isSucces: false);

      }
      else {
        return ApiResponse(responsecode: statuscode, responsdata: decodeddata, isSucces: false);
      }



    }
    catch(e){
      return ApiResponse(responsecode: -1, responsdata: null, isSucces: false, error: e.toString());
    }

  }
  static Future<ApiResponse> postRequest({required String url, required Map<String, dynamic> ? body}) async {

    try{

      Uri uri=Uri.parse(url);
      _logRequest(url, body: body);
      SharedPreferences sharedPreferences=await SharedPreferences.getInstance();

      Response response=await post(uri,
      headers: {
        'Accept':'application/json',
        'Content-Type':'application/json',
        'token': ?sharedPreferences.getString('token'),
      } ,
      body: body !=null ? jsonEncode(body):null
      );
      _logResponse(url, response);
      final  int statuscode=response.statusCode;
      final decodeddata=jsonDecode(response.body);

      if(statuscode==200|| statuscode==201){
        return ApiResponse(responsecode: statuscode, responsdata: decodeddata, isSucces: true);
      } else if(statuscode==401) {
        await _moveToLogin();
        return ApiResponse(responsecode: -1, responsdata: null, isSucces: false);

      } else {
        return ApiResponse(responsecode: statuscode, responsdata: decodeddata, isSucces: false);
      }



    }
    catch(e){
      return ApiResponse(responsecode: -1, responsdata: null, isSucces: false, error: e.toString());
    }

  }
  static void _logRequest(String url, {Map<String, dynamic> ? body} ){
    _logger.i(
      'url=> $url\n'
          'Request body=> $body\n'
    );

  }


  static void _logResponse(String url, Response response ){
    _logger.i(
        'url=> $url\n'
            'Status code => ${response.statusCode}\n'
            'Response body =>${response.body}\n'
    );

  }

  static Future<void> _moveToLogin()async {
    AuthController.clearUserData();
    Navigator.pushAndRemoveUntil(TaskManager.navigator.currentContext!, MaterialPageRoute(builder: (context) => Login(),), (predicate)=>false);

  }

}



class ApiResponse{

  final int responsecode;
  final dynamic responsdata;
  final bool isSucces;
  final String? error;

  ApiResponse({required this.responsecode, required this.responsdata, required this.isSucces,  this.error='Something went wrong'});
}



