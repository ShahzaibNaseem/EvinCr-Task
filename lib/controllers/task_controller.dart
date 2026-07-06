import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class TaskController extends ChangeNotifier {
  final List<TaskModel> _tasks = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<TaskModel> get tasks => List.unmodifiable(_tasks);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTasks() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/todos?_limit=5');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _tasks.clear();
        for (var item in data) {
          _tasks.add(TaskModel(
            id: item['id'].toString(),
            title: item['title'] as String,
            description: 'Daily wellness activity check-in #${item['id']}',
            isCompleted: item['completed'] as bool? ?? false,
          ));
        }
      } else {
        _errorMessage = 'Failed to load tasks from server (Code: ${response.statusCode})';
      }
    } catch (e) {
      _errorMessage = 'Network error: $e. Using local data.';
      _loadFallbackTasks();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _loadFallbackTasks() {
    _tasks.clear();
    _tasks.addAll([
      TaskModel(
        id: '1',
        title: 'Morning Cardio Workout',
        description: '30-minute steady-state run on the treadmill.',
        isCompleted: true,
      ),
      TaskModel(
        id: '2',
        title: 'Hydration Intake Goal',
        description: 'Drink at least 2.5 liters of water throughout the day.',
        isCompleted: false,
      ),
      TaskModel(
        id: '3',
        title: 'Meal Prep Plan',
        description: 'Prepare high-protein lunch and dinner meals for the week.',
        isCompleted: false,
      ),
    ]);
  }

  void addTask(String title, String description) {
    if (title.trim().isEmpty) return;
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
    );
    _tasks.insert(0, newTask);
    notifyListeners();
  }

  void toggleTaskCompletion(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}
