class Task {
  String? id; // key from Realtime Database
  String title;
  String description;
  bool isCompleted;

  Task({
    this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
  });

  // Convert Task to Map for Firebase
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
    };
  }

  // Convert Map from Firebase to Task
  factory Task.fromMap(String id, Map<dynamic, dynamic> map) {
    return Task(
      id: id,
      title: map['title'],
      description: map['description'],
      isCompleted: map['isCompleted'] ?? false,
    );
  }
}
