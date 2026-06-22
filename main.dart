import 'task.dart';
import 'task_manager.dart';
import 'dart:io';

void main() {
  print("1. Add Task");
  TaskManager manager = TaskManager();

  while (true) {
    stdout.write("Choose option: ");
    String? choice = stdin.readLineSync();
    switch (choice) {
      case '1':
        addTask(manager);
        break;

      case '2':
        manager.viewAllTasks();
        break;
      case '3':
        manager.viewCompletedTasks();
        break;

      case '4':
        manager.viewPendingTasks();
        break;
      case '5':
        editTask(manager);
        break;

      case '6':
        deleteTask(manager);
        break;
    }
  }
}

void addTask(TaskManager manager) {
  stdout.write("enter tittle");
  String title = stdin.readLineSync()!;

  stdout.write("description");
  String description = stdin.readLineSync()!;

  stdout.write("Enter due date (YYYY-MM-DD): ");
  DateTime dueDate = DateTime.parse(stdin.readLineSync()!);

  Task task = Task(title: title, description: description, dueDate: dueDate);
  manager.addTask(task);
}

void editTask(TaskManager manager) {
  manager.viewAllTasks();

  stdout.write("index ");
  int index = int.parse(stdin.readLineSync()!);
  stdout.write("enter new tittle");
  String newtitle = stdin.readLineSync()!;

  stdout.write("newdescription");
  String newdescription = stdin.readLineSync()!;

  stdout.write("Enter newdue date (YYYY-MM-DD): ");
  DateTime newdueDate = DateTime.parse(stdin.readLineSync()!);

  manager.editTask(
    index,
    title: newtitle,
    description: newdescription,
    dueDate: newdueDate,
  );
}

void deleteTask(TaskManager manager) {
  manager.viewAllTasks();

  stdout.write("Enter task number to delete: ");

  int index = int.parse(stdin.readLineSync()!) - 1;

  manager.deletTask(index);
}
