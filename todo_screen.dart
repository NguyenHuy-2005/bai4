import 'package:bai4/providers/todo_provider.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:bai4/methodextention/extention.dart';

class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<AddTodoScreen> {
  final TextEditingController controller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('them cong viec')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'nhap cong viec',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final result = Extention.validate(value);
                //neu gia tri dung se ko bao do
                if (result == errorType.valid) return null;
                return Extention.messageEror(result);
              },
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isEmpty) return;
                if (formkey.currentState!.validate()) {
                  Provider.of<TodoProvider>(
                    context,
                    listen: false,
                  ).addTodo(controller.text);
                  Navigator.pop(context);
                }
              },
              child: const Text('them'),
            ),
          ],
        ),
      ),
    );
  }
}
