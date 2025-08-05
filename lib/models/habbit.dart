class Habbit {
  int id;
  String name;
  String description;
  bool isDone;
  int steakCount;
  Habbit({
    required this.id,
    required this.name,
    required this.description,
    this.isDone = false,
    this.steakCount = 0,
  });

  factory Habbit.fromJson(Map<String, dynamic> json) {
    return Habbit(
      id: json['id'] ?? 0,
      name: json['name'],
      description: json['description'],
      isDone: json['isDone'],
      steakCount: json['steakCount'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'isDone': isDone,
      'id': id,
      'steakCount': steakCount,
    };
  }
}
