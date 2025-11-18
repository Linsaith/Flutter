import 'package:flutter/material.dart';

// Clase Task
class Task {
  String title;
  String description;
  bool completed;

  Task({
    required this.title,
    required this.description,
    this.completed = false,
  });
}

// Clase TodoList
class TodoList {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  List<Task> get completedTasks =>
      _tasks.where((task) => task.completed).toList();

  void addTask(Task task) {
    _tasks.add(task);
  }

  void toggleTask(Task task) {
    task.completed = !task.completed;
  }

  void removeTask(Task task) {
    _tasks.remove(task);
  }
}

// Widget principal
class EjercicioDart3 extends StatefulWidget {
  const EjercicioDart3({super.key});

  @override
  State<EjercicioDart3> createState() => _EjercicioDart3State();
}

class _EjercicioDart3State extends State<EjercicioDart3> {
  final TodoList todoList = TodoList();
  final titleController = TextEditingController();
  final descController = TextEditingController();

  bool showCompletedOnly = false;

  void _addTask() {
    if (titleController.text.isEmpty) return;

    setState(() {
      todoList.addTask(Task(
        title: titleController.text,
        description: descController.text,
      ));
    });

    titleController.clear();
    descController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final List<Task> visibleTasks =
        showCompletedOnly ? todoList.completedTasks : todoList.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tareas'),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(
              showCompletedOnly ? Icons.check_circle : Icons.list,
            ),
            onPressed: () {
              setState(() {
                showCompletedOnly = !showCompletedOnly;
              });
            },
            tooltip:
                showCompletedOnly ? "Ver todas" : "Ver solo completadas",
          ),
        ],
      ),
      body: Column(
        children: [
          // Formulario
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: "Título",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: "Descripción",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _addTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                  ),
                  child: const Text("Agregar tarea"),
                ),
              ],
            ),
          ),
          const Divider(),
          // Lista de tareas
          Expanded(
            child: ListView.builder(
              itemCount: visibleTasks.length,
              itemBuilder: (_, index) {
                final task = visibleTasks[index];
                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),
                  leading: Checkbox(
                    value: task.completed,
                    onChanged: (_) {
                      setState(() {
                        todoList.toggleTask(task);
                      });
                    },
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        todoList.removeTask(task);
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
