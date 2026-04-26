import 'package:confirm_dialog/confirm_dialog.dart';
import 'package:flutter/material.dart';

class TabActivity extends StatefulWidget {
  var item;
  int index;
  final Function handleDeleteTask;
  TabActivity({
    super.key,
    required this.item,
    required this.handleDeleteTask,
    required this.index,
  });

  @override
  State<TabActivity> createState() => _TabActivityState();
}

class _TabActivityState extends State<TabActivity> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        color: widget.index % 2 == 0 ? Colors.blue : Colors.green,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.item.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            InkWell(
              onTap: () async {
                if (await confirm(context)) {
                  widget.handleDeleteTask(widget.item.id);
                }
                return;
              },
              child: Icon(Icons.delete_outline, size: 20, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
