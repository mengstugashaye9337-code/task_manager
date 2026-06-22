class Task {
  String title;
  String description;
  DateTime dueDate;
  bool isCompleted;

  Task({
    required this.title,
    required this.description,
    required this.dueDate,
    this.isCompleted = false,
  });
  @override
  String toString() {
    return '''
   Title: $title
Description: $description
Due Date: $dueDate
Status: ${isCompleted ? "Completed" : "Pending"}
''';
  }
}
