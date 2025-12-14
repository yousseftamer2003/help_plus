class User {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? token;

  User({this.id, this.name, this.email, this.phone, this.token});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      token: json['data'],
    );
  }
}
