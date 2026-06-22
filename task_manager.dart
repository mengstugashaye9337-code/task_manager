import 'task.dart';

class TaskManager {
  List<Task> tasks = [];
  void addTask(Task task) {
    tasks.add(task);
    print("succesfully added");
  }

  void viewAllTasks() {
    for (int i = 0; i < tasks.length; i = i++) {
      print(tasks[i = 1]);
    }
  }

  void viewCompletedTasks() {
    var completedtask = tasks.where((task) => task.isCompleted);
    for (var task in completedtask) {
      print(task);
    }
  }

  void viewPendingTasks() {
    var pendingTasks = tasks.where((task) => !task.isCompleted);

    for (var task in pendingTasks) {
      print(task);
    }
  }

  void editTask(
    int index, {
    String? title,
    String? description,
    DateTime? dueDate,
    bool? isCompleted,
  }) {
    if (index < 0 || index >= tasks.length) {
      print("Invalid task.");
      return;
    }
    if (title != null) tasks[index].title = title;
    if (description != null) tasks[index].description = description;
    if (dueDate != null) tasks[index].dueDate = dueDate;
    if (isCompleted != null) tasks[index].isCompleted = isCompleted;
    print("Task updated.");
  }

  void deletTask(int index) {
    if (index < 0 || index >= tasks.length) {
      print("Invalid task.");
      return;
    }
    tasks.removeAt(index);
  }
}
