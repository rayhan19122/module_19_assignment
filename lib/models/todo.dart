class Todo {
  final String? id;
  final String title;
  final String description;

  Todo({
    this.id,
    required this.title,
    required this.description,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    // Try all possible ID field names from Firestore-backed APIs
    final id = json['docId']
        ?? json['doc_id']
        ?? json['id']
        ?? json['_id']
        ?? json['todoId']
        ?? json['todo_id']
        ?? '';

    return Todo(
      id: id.toString(),
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
    };
  }

  Todo copyWith({String? id, String? title, String? description}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }
}