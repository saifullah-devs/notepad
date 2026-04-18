class Note {
  final int? id;
  final String title;
  final String body;
  final DateTime createTime;
  final DateTime updateTime;

  Note({
    this.id,
    required this.title,
    required this.body,
    required this.createTime,
    required this.updateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'createTime': createTime.toIso8601String(),
      'updateTime': updateTime.toIso8601String(),
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      body: map['body'],
      createTime: DateTime.parse(map['createTime']),
      updateTime: DateTime.parse(map['updateTime']),
    );
  }

  Note copyWith({
    int? id,
    String? title,
    String? body,
    DateTime? createTime,
    DateTime? updateTime,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      createTime: createTime ?? this.createTime,
      updateTime: updateTime ?? this.updateTime,
    );
  }
}
