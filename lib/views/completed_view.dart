import 'package:flutter/material.dart';
import 'package:todo_app/app_design.dart';
import 'package:todo_app/controllers/to_do_controller.dart';
import 'package:todo_app/models/to_do_model.dart';
import 'package:todo_app/views/components/add_task_dialog.dart';
import 'package:todo_app/views/components/bottom_app_bar.dart';
import 'package:todo_app/views/components/to_do_list_widget.dart';

class CompletedView extends StatefulWidget {
  const CompletedView({super.key});

  @override
  State<CompletedView> createState() => _CompletedViewState();
}

class _CompletedViewState extends State<CompletedView> {
  final controller = ToDoController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.getTasks());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _openAddDialog() async {
    final result = await showDialog<ToDoModel>(
      context: context,
      builder: (_) => AddTaskDialog(),
    );
    if (result == null) return;
    await controller.newTask(result.title, result.description);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        final tasks = controller.tasks
            .where((task) => task.toBeDone == false)
            .toList();
        return Scaffold(
          appBar: AppBar(title: const Text('TodoList'), centerTitle: true),
          body: tasks.isEmpty
              ? Center(
                  child: ElevatedButton(
                    onPressed: _openAddDialog,
                    child: const Text(
                      'Lista vuota, aggiungi task',
                      style: TextStyle(fontSize: AppDesign.bigText),
                    ),
                  ),
                )
              : ToDoListWidget(tasks: tasks, controller: controller),
          floatingActionButton: FloatingActionButton(
            onPressed: _openAddDialog,
            child: Icon(Icons.add),
          ),
          bottomNavigationBar: BottomNavBar(currentIndex: 1),
        );
      },
    );
  }
}
