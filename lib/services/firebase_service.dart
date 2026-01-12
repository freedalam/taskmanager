import 'package:firebase_database/firebase_database.dart';
import '../models/task.dart';

class FirebaseService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('tasks');

  // Add Task
  Future<void> addTask(Task task) async {
    await _dbRef.push().set(task.toMap());
  }

  // Get all Tasks
  DatabaseReference getTasks() {
    return _dbRef;
  }

  // Update Task
  Future<void> updateTask(Task task) async {
    await _dbRef.child(task.id!).update(task.toMap());
  }

  // Delete Task
  Future<void> deleteTask(String id) async {
    await _dbRef.child(id).remove();
  }
}
