import 'package:flutter/material.dart';
import 'package:todo_app/app_design.dart';
import 'package:todo_app/models/to_do_model.dart';

class AddTaskDialog extends StatefulWidget {
  final ToDoModel? todo;

  const AddTaskDialog({super.key, this.todo});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late bool _toBeDone;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.todo?.description ?? '',
    );
    _toBeDone = widget.todo?.toBeDone ?? true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose(); // va chiamato dopo!
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (widget.todo == null) {
        final newTask = ToDoModel(
          title: _titleController.text,
          description: _descriptionController.text,
        );
        Navigator.pop(context, newTask);
      }
      if (widget.todo != null) {
        final updatedTask = ToDoModel(
          id: widget.todo?.id,
          title: _titleController.text,
          description: _descriptionController.text,
          toBeDone: _toBeDone,
        );
        Navigator.pop(context, updatedTask);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.todo == null ? 'Aggiungi task' : 'Modifica task'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppDesign.spaceSmall),
                child: TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(labelText: 'Titolo'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Campo obbligatorio'
                      : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppDesign.spaceSmall),
                child: TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(labelText: 'Descrizione'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Campo obbligatorio'
                      : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppDesign.spaceSmall),
                child: TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _toBeDone = !_toBeDone;
                    });
                  },
                  label: const Text('Completato?'),
                  icon: Icon(
                    _toBeDone == false
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                    size: 25,
                  ),
                ),
              ),
              SizedBox(height: AppDesign.spaceMedium),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Salva'),
              ),
              SizedBox(height: AppDesign.spaceSmall),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Annulla'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
