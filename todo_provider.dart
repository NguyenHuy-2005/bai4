import 'package:bai4/models/todo_model.dart';
import 'package:bai4/repository/todo_repository.dart';
import 'package:flutter/material.dart';

class TodoProvider extends ChangeNotifier {
  //khoi tao
  final TodoRepository _repository = TodoRepository();
  List<Todo> _todos = [];
  List<Todo> get todos => _todos;

  //tai du lieu tu o cung len

  Future<void> loadTodo() async {
    _todos = await _repository.getTodo();
    notifyListeners();
  }

  //them
  Future<void> addTodo(String title) async {
    final newTodo = Todo(
      id: DateTime.now().toString(),
      title: title,
      isCompleted: false,
    );

    //luu xuong db
    await _repository.addTodo(newTodo);
    //luu xong thi load lai cho UI cap nhat
    await loadTodo();
  }

  Future<void> toggleStatus(String id) async {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      final todo = _todos[index];
      // đảo ngược trạng thái
      todo.isCompleted = !todo.isCompleted;

      await _repository.updateTodo(todo);
      await loadTodo();
    }
  }

  // xóa
  Future<void> removeTodo(String id) async {
    await _repository.deleteTodo(id);
    await loadTodo();
  }
}
