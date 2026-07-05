class RegisterRequest {
  RegisterRequest({
    this.username,
    this.password,
    this.phoneNumber,
    this.email,
    this.firstName,
    this.lastName,

  });

  RegisterRequest.fromJson(dynamic json) {
    username = json['username'];
    password = json['password'];
    phoneNumber = json['phoneNumber'];
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['lastName'];

  }
  String? username;
  String? password;
  String? phoneNumber;
  String? email;
  String? firstName;
  String? lastName;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['username'] = username;
    map['password'] = password;
    map['phoneNumber'] = phoneNumber;
    map['email'] = email;
    map['firstName'] = firstName;
    map['lastName'] = lastName;

    return map;
  }
}
