class store_model {
  final int id;
  final String name;
  final String username;

  store_model({
    required this.id,
    required this.name,
    required this.username,
  });

  factory store_model.fromJson(Map<String, dynamic> json) {
    return store_model(
      id: json['id'],
      name: json['name'],
      username: json['username'],
    );
  }
}