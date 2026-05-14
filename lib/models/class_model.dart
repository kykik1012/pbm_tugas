class class_model {
  final int id;
  final String name;

  class_model({
    required this.id,
    required this.name,
  });

  factory class_model.fromJson(Map<String, dynamic> json) {
    return class_model(
      id: json['id'],
      name: json['name'],
    );
  }
}