import 'package:bai4/helper/database_helper.dart';
import 'package:bai4/models/todo_model.dart';
import 'package:sqflite/sql.dart';


class TodoRepository {
  final DatabaseHelper _dbHelper=DatabaseHelper();
  //lay toan bo danh sach
  Future<List<Todo>> getTodo() async{
      final db=await _dbHelper.database;
      final List<Map<String,dynamic>> maps=await db.query('todos');

      //chuyen list<map> thanh list<todo>
      return List.generate(maps.length,(i)=>Todo.fromMap(maps[i]));
  } 

  //them moi
  Future<void> addTodo(Todo todo) async{
    final db=await _dbHelper.database;
    await db.insert('todos',
    todo.toMap(),
    conflictAlgorithm: ConflictAlgorithm.replace,//neu trung id thi ghi de len
    );
  }

  //update
  Future<void> updateTodo(Todo todo) async{
    final db=await _dbHelper.database;
    await db.update('todos',
     todo.toMap(),
     where: 'id=?',
     whereArgs: [todo.id]);
  }

  //delete
  Future<void> deleteTodo(String id ) async{
    final db=await _dbHelper.database;
    await db.delete('todos',where: 'id=?',whereArgs: [id]);
  }
}