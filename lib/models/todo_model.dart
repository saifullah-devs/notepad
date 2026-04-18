class Todo {
  final int? id;
  final String title;
  final bool isComplete;
  final DateTime createTime;
  final DateTime updateTime;

  Todo({
    this.id,
    required this.title,
    required this.isComplete,
    required this.createTime,
    required this.updateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isComplete': isComplete ? 1 : 0,
      'createTime': createTime.toIso8601String(),
      'updateTime': updateTime.toIso8601String(),
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      isComplete: map['isComplete'] == 1,
      createTime: DateTime.parse(map['createTime']),
      updateTime: DateTime.parse(map['updateTime']),
    );
  }

  Todo copyWith({
    int? id,
    String? title,
    bool? isComplete,
    DateTime? createTime,
    DateTime? updateTime,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isComplete: isComplete ?? this.isComplete,
      createTime: createTime ?? this.createTime,
      updateTime: updateTime ?? this.updateTime,
    );
  }
}
