class ToDoModel {
  final String? id;
  final String title;
  final String description;
  final bool toBeDone;

  ToDoModel({
    this.id,
    required this.title,
    required this.description,
    this.toBeDone = true,
  });

  Map<String, dynamic> toMap() {
    final map = {
      'id': id.toString(),
      'title': title.toString(),
      'description': description.toString(),
      'to_be_done': toBeDone ? 1 : 0,
    };

    return map;
  }

  factory ToDoModel.fromMap(Map<String, dynamic> map) {
    return ToDoModel(
      id: map['id'].toString(),
      title: map['title'].toString(),
      description: map['description'].toString(),
      toBeDone: map['to_be_done'] == 1 ? true : false,
    );
  }
}
