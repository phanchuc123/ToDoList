import 'package:flutter/material.dart';
import 'package:flutterv1/models/item.dart';
import 'package:flutterv1/widgets/model_bottom.dart';
import 'package:flutterv1/widgets/tab_activity.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  final List<DataItem> items = [];
  void _handleAddTask(String title) {
    final newItem = DataItem(id: DateTime.now().toString(), title: title);
    setState(() {
      items.add(newItem);
    });
  }

  void _handleDeleteTask(String id) {
    setState(() {
      items.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    print('rebuild');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'ToDoList',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 0, 89, 255),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ), // doi xung trai phai, tren duoi
        child: Column(
          children: items
              .map(
                (item) => TabActivity(
                  index: items.indexOf(item),
                  item: item,
                  handleDeleteTask: _handleDeleteTask,
                ),
              )
              .toList(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            isScrollControlled:
                true, // Cho phép cuộn khi bàn phím xuất hiện (man hinh ngang)
            context: context,
            builder: (BuildContext context) {
              return ModelBottom(addTask: _handleAddTask);
            },
          );
        },
        child: const Icon(Icons.add, size: 40),
      ),
    );
  }
}
