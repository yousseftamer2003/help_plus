class Role {
  final int id;
  final String name;
  final String nameAr;

  Role({required this.id, required this.name, required this.nameAr});

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      name: json['name'],
      nameAr: json['nameLocalization'],
    );
  }
}