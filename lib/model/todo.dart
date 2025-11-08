class Todo {
  final String id;
  final String text;
  final bool isDone;

  const Todo({required this.id, required this.text, this.isDone = false});

  factory Todo.create(String text) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    return Todo(id: id, text: text, isDone: false);
  }

  Todo copyWith({String? id, String? text, bool? isDone}) {
    return Todo(
      id: id ?? this.id,
      text: text ?? this.text,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'isDone': isDone,
      };

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
        id: json['id'] as String,
        text: json['text'] as String,
        isDone: json['isDone'] as bool? ?? false,
      );
}
