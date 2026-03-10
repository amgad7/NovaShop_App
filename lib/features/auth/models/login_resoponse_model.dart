class LoginResponseModel {
  String? token;
  int? id;
  String? username;
  String? email;
  String? firstName;
  String? lastName;
  String? image;

  LoginResponseModel({
    this.token,
    this.id,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.image,
  });

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    token = json['accessToken'];
    id = json['id'];
    username = json['username'];
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accessToken'] = token;
    data['id'] = id;
    data['username'] = username;
    data['email'] = email;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['image'] = image;
    return data;
  }
}
