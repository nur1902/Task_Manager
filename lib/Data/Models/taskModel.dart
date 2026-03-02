// "_id": "699332cc31f967e218aef017",
// "title": "subject 12345",
// "description": "dj baharul",
// "status": "New",
// "email": "nur@nur.com",
// "createdDate": "2026-02-04T06:44:24.701Z"

import 'dart:convert';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final String status;
  final String email;
  final String createdDate;

  TaskModel({required this.id, required this.title, required this.description, required this.status, required this.email, required this.createdDate});

  factory TaskModel.formJson(Map<String, dynamic> jsonData){
    return TaskModel(
        id: jsonData['_id'],
        title: jsonData['title'],
        description: jsonData['description'],
        status: jsonData['status'],
        email: jsonData['email'],
        createdDate: jsonData['createdDate']);
  }
}


