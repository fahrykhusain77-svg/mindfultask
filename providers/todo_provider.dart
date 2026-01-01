import 'package:flutter/material.dart';

import '../db/todo_db.dart';
import '../models/todo_model.dart';

enum TodoFilter { all, today, completed, pending }

class TodoProvider extends ChangeNotifier {
  final TodoDB _db = TodoDB.instance;

  List<Todo> _todos = [];
  TodoFilter _filter = TodoFilter.all;

  int? _currentUserId;

  // ============================
  //        GETTERS
  // ============================
  List<Todo> get todos => _todos;
  TodoFilter get filter => _filter;

  List<Todo> get filteredTodos {
    final now = DateTime.now();

    switch (_filter) {
      case TodoFilter.today:
        return _todos.where((t) {
          if (t.date == null) return false;
          return t.date!.year == now.year &&
              t.date!.month == now.month &&
              t.date!.day == now.day;
        }).toList();

      case TodoFilter.completed:
        return _todos.where((t) => t.isDone).toList();

      case TodoFilter.pending:
        return _todos.where((t) => !t.isDone).toList();

      case TodoFilter.all:
        return _todos;
    }
  }

  // ============================
  //        FILTER
  // ============================
  void setFilter(TodoFilter value) {
    _filter = value;
    notifyListeners();
  }

  // ============================
  // NOTE: load todo sesuai user login
  // ============================
  Future<void> loadTodosByUser(int userId) async {
    _currentUserId = userId;
    _todos = await _db.getTodosByUser(userId);
    notifyListeners();
  }

  // ============================
  //        N0NTE: add todo
  // ============================
  Future<void> addTodo({
    required int userId,
    required String title,
    String? description,
    DateTime? date,
  }) async {
    final todo = Todo(
      userId: userId,
      title: title,
      description: description,
      date: date,
      createdAt: DateTime.now(),
      isDone: false,
    );

    await _db.insertTodo(todo);
    await loadTodosByUser(userId);
  }

  // ============================
  //       NOTE: update todo
  // ============================
  Future<void> updateTodo(Todo todo) async {
    await _db.updateTodo(todo);
    await loadTodosByUser(todo.userId);
  }

  // ============================
  //        NOTE: delete todo
  // ============================
  Future<void> delete(int id) async {
    await _db.deleteTodo(id);
    if (_currentUserId != null) {
      await loadTodosByUser(_currentUserId!);
    }
  }

  // ============================
  //        TOGGLE STATUS
  // ============================
  Future<void> toggleStatus(int id) async {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final todo = _todos[index];
    final updated = Todo(
      id: todo.id,
      userId: todo.userId,
      title: todo.title,
      description: todo.description,
      date: todo.date,
      createdAt: todo.createdAt,
      isDone: !todo.isDone,
    );

    await updateTodo(updated);
  }

  // ============================
  //   COMPATIBILITY METHOD
  //   untuk CalendarPage
  // ============================
  Future<void> toggleTodoCompletion(int todoId, int userId) async {
    await toggleStatus(todoId);
  }

  // ============================
  //        CLEAR (LOGOUT)
  // ============================
  void clear() {
    _todos = [];
    _currentUserId = null;
    notifyListeners();
  }
}
