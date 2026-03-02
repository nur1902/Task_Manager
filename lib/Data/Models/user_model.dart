 class UserModel {
  final String id;
  String email;
  String firstname;
  String lastname;
  String mobile;
  String photo;
  UserModel({required this.id, required this.email, required this.firstname, required this.lastname, required this.mobile, required this.photo});
  
  factory UserModel.fromJson(Map<String, dynamic> jsondata){
    return UserModel(id: jsondata['_id'] ,
        email: jsondata['email'],
        firstname: jsondata['firstName'],
        lastname: jsondata['lastName'],
        mobile: jsondata['mobile'],
        photo: jsondata['photo'] ?? '',
    );
  }
  Map<String, dynamic> toJson(){
    return {
      "_id":id,
      "email":email,
      "firstName":firstname,
      "lastName":lastname,
      "mobile":mobile,

    };
  }


}

