class role_model {
  final int id;
  final String name;

  role_model({
    required this.id,
    required this.name,
  });

  factory role_model.fromJson(Map<String, dynamic> json) {
    return role_model(
      id: json['id'],
      name: json['name'],
    );
  }
}