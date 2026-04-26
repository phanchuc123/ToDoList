import 'package:flutter/material.dart';

class ModelBottom extends StatefulWidget {
  const ModelBottom({super.key, required this.addTask});
  final Function addTask;
  @override
  State<ModelBottom> createState() => _ModelBottomState();
}

class _ModelBottomState extends State<ModelBottom> {
  String textValue = '';
  void _handleOnclick(BuildContext context) {
    if (textValue.isEmpty) return;
    widget.addTask(textValue);
    Navigator.pop(context); // Đóng modal sau khi thêm task
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(
        context,
      ).viewInsets, // Đảm bảo không bị che bởi bàn phím
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            TextField(
              onChanged: (text) {
                textValue = text;
              },
              decoration: InputDecoration(
                labelText: 'Enter task...',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {
                  _handleOnclick(context);
                },
                child: Text('Add Task'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
