class TaskstatuscountModel {

  final String status;
  final int sum;

  TaskstatuscountModel({required this.status, required this.sum});

  factory TaskstatuscountModel.formJson(Map<String, dynamic> jsonData){
    return TaskstatuscountModel(
        status: jsonData['_id'],
        sum: jsonData['sum']);
  }

}