import 'package:flutter/material.dart';
import 'package:todo_app/app_design.dart';
import 'package:todo_app/controllers/to_do_controller.dart';
import 'package:todo_app/models/to_do_model.dart';
import 'package:todo_app/views/components/add_task_dialog.dart';

class ToDoListWidget extends StatelessWidget {
  const ToDoListWidget({
    super.key,
    required this.tasks,
    required this.controller,
  });

  final List<ToDoModel> tasks;
  final ToDoController controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Dismissible(
          key: Key(task.id!),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) {
            final status = !task.toBeDone;

            controller.updateToDo(task.id!, null, null, status);
          },
          background: Container(
            padding: EdgeInsets.all(AppDesign.spaceMedium),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: task.toBeDone ? AppDesign.done : AppDesign.notDone,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  task.toBeDone
                      ? Icons.check_box
                      : Icons.check_box_outline_blank,
                ),
              ],
            ),
          ),
          child: Card(
            margin: const EdgeInsets.all(AppDesign.spaceSmall),
            color: task.toBeDone ? AppDesign.notDone : AppDesign.done,
            child: ListTile(
              title: Text(
                task.title,
                style: const TextStyle(fontSize: AppDesign.bigText),
              ),
              subtitle: Text(
                task.description,
                style: const TextStyle(fontSize: AppDesign.smallText),
              ),
              trailing: Wrap(
                spacing: 5,
                children: [
                  IconButton(
                    onPressed: () async {
                      final result = await showDialog<ToDoModel>(
                        context: context,
                        builder: (_) => AddTaskDialog(todo: task),
                      );
                      if (result == null) return;
                      await controller.updateToDo(
                        result.id!,
                        result.title,
                        result.description,
                        result.toBeDone,
                      );
                    },
                    icon: Icon(Icons.edit),
                  ),
                  IconButton(
                    onPressed: () async {
                      await controller.deleteToDo(task.id!);
                    },
                    icon: Icon(Icons.delete),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
