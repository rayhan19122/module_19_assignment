import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  static const String _baseUrl =
      'https://todo-restapi-crud-render.onrender.com';

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'User-Agent': 'Flutter/TodoApp',
  };

  // ─────────────────────────────────────
  // POST /create_todo
  // ─────────────────────────────────────
  Future<Todo> createTodo(Todo todo) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/create_todo'),
        headers: _headers,
        body: json.encode(todo.toJson()),
      );

      print('POST /create_todo → Status: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data')) {
            return Todo.fromJson(data['data']);
          }
          return Todo.fromJson(data);
        }
        throw Exception('Unexpected response format');
      } else {
        throw Exception('Failed to create todo: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in createTodo: $e');
      rethrow;
    }
  }

  // ─────────────────────────────────────
  // GET /get_all_todo
  // ─────────────────────────────────────
  Future<List<Todo>> getAllTodos() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/get_all_todo'),
        headers: _headers,
      );

      print('GET /get_all_todo → Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Print raw response for debugging ID field
        print('RAW RESPONSE: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}');

        List<dynamic> todoList;

        if (data is List) {
          todoList = data;
        } else if (data is Map && data.containsKey('data')) {
          todoList = data['data'] as List;
        } else if (data is Map && data.containsKey('todos')) {
          todoList = data['todos'] as List;
        } else {
          throw Exception('Unexpected response format');
        }

        // Debug: print first item keys to identify the ID field
        if (todoList.isNotEmpty) {
          print('FIRST ITEM KEYS: ${todoList[0].keys.toList()}');
          print('FIRST ITEM: ${todoList[0]}');
        }

        return todoList.map((json) => Todo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load todos: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getAllTodos: $e');
      rethrow;
    }
  }

  // ─────────────────────────────────────
  // GET /get_todo_by_id/:id
  // ─────────────────────────────────────
  Future<Todo> getTodoById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/get_todo_by_id/$id'),
        headers: _headers,
      );

      print('GET /get_todo_by_id/$id → Status: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data')) {
            return Todo.fromJson(data['data']);
          }
          return Todo.fromJson(data);
        }
        throw Exception('Unexpected response format');
      } else {
        throw Exception('Failed to load todo $id: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getTodoById: $e');
      rethrow;
    }
  }

  // ─────────────────────────────────────
  // PUT /update_todo_by_id/:id
  // ─────────────────────────────────────
  Future<Todo> updateTodoById(String id, Todo todo) async {
    try {
      print('Attempting UPDATE with ID: $id');

      final response = await http.put(
        Uri.parse('$_baseUrl/update_todo_by_id/$id'),
        headers: _headers,
        body: json.encode(todo.toJson()),
      );

      print('PUT /update_todo_by_id/$id → Status: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data')) {
            return Todo.fromJson(data['data']);
          }
          return todo.copyWith(id: id);
        }
        return todo.copyWith(id: id);
      } else {
        throw Exception('Failed to update todo $id: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in updateTodoById: $e');
      rethrow;
    }
  }

  // ─────────────────────────────────────
  // DELETE /delete_todo_by_id/:id
  // ─────────────────────────────────────
  Future<bool> deleteTodoById(String id) async {
    try {
      print('Attempting DELETE with ID: $id');

      final response = await http.delete(
        Uri.parse('$_baseUrl/delete_todo_by_id/$id'),
        headers: _headers,
      );

      print('DELETE /delete_todo_by_id/$id → Status: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Failed to delete todo $id: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in deleteTodoById: $e');
      rethrow;
    }
  }
}