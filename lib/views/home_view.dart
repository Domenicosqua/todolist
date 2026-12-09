import 'package:flutter/material.dart';
import 'package:todo_app/app_design.dart';
import 'package:todo_app/controllers/to_do_controller.dart';
import 'package:todo_app/models/to_do_model.dart';
import 'package:todo_app/views/components/add_task_dialog.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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
        final tasks = controller.tasks;
        return Scaffold(
          appBar: AppBar(title: const Text('TodoList'), centerTitle: true),
          body: tasks.isEmpty
              ? Center(
                  child: ElevatedButton(
                    onPressed: _openAddDialog,
                    child: const Text(
                      'Lista vuota, aggiungi task',
                      style: const TextStyle(fontSize: AppDesign.bigText),
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return Card(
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
                                  index,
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
                    );
                  },
                ),
          floatingActionButton: FloatingActionButton(
            onPressed: _openAddDialog,
            child: Icon(Icons.add),
          ),
        );
      },
    );
  }
}
