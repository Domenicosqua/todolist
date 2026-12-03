import 'package:flutter/material.dart';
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
                    child: const Text('Lista vuota, aggiungi task'),
                  ),
                )
              : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      color: task.toBeDone
                          ? Colors.amberAccent.shade100
                          : Colors.green.shade100,
                      child: ListTile(
                        title: Text(task.title),
                        subtitle: Text(task.description),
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
