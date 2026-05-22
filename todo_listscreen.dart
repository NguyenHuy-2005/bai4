import 'package:bai4/models/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../screen/todo_screen.dart';// Thay đổi đường dẫn cho đúng với cấu trúc thư mục của bạn

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});
  @override
  State<TodoListScreen> createState() => _TodoListscreenState();
}

class _TodoListscreenState extends State<TodoListScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // gọi lệnh tải dữ liệu ngay khi màn hình mở lên
    // listen: false vì trong initState không được vẽ lại UI
    Provider.of<TodoProvider>(context, listen: false).loadTodo();
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo List (Provider)")),
      // nút FloatingActionButton để chuyển sang màn hình thêm
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddTodoScreen()),
          );
        },
      ),
      // body dùng Consumer để tự vẽ lại khi list thay đổi
      body: Consumer<TodoProvider>(
        builder: (context, provider, child) {
          if (provider.todos.isEmpty) {
            return Center(child: Text("Chưa có công việc nào!"));
          }

          return ListView.builder(
            itemCount: provider.todos.length,
            itemBuilder: (context, index) {
              final todo = provider.todos[index];
              return ListTile(
                title: Text(
                  todo.title,
                  style: TextStyle(
                    // gạch ngang nếu đã hoàn thành
                    decoration: todo.isCompleted
                        ? TextDecoration.lineThrough
                        : null,
                    color: todo.isCompleted ? Colors.grey : Colors.black,
                  ),
                ),
                leading: Checkbox(
                  value: todo.isCompleted,
                  onChanged: (val) {
                    // gọi hàm trong Provider để đổi trạng thái
                    provider.toggleStatus(todo.id);
                  },
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    // gọi hàm xóa
                    provider.removeTodo(todo.id);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
