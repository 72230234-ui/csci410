import 'package:flutter/material.dart';

void main() {
  runApp(const StudyPlannerApp());
}

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const StudyPlannerHomePage(),
    );
  }
}

class StudyTask {
  final String title;
  final String subject;
  final int minutes;
  bool isDone;

  StudyTask({
    required this.title,
    required this.subject,
    required this.minutes,
    this.isDone = false,
  });
}

class StudyPlannerHomePage extends StatefulWidget {
  const StudyPlannerHomePage({super.key});

  @override
  State<StudyPlannerHomePage> createState() => _StudyPlannerHomePageState();
}

class _StudyPlannerHomePageState extends State<StudyPlannerHomePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _minutesController = TextEditingController();

  String _selectedSubject = 'Flutter';

  final List<StudyTask> _tasks = [];

  @override
  void dispose() {
    _titleController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  void _addTask() {
    final title = _titleController.text.trim();
    final minutesText = _minutesController.text.trim();

    if (title.isEmpty || minutesText.isEmpty) return;

    final minutes = int.tryParse(minutesText);
    if (minutes == null || minutes <= 0) return;

    setState(() {
      _tasks.add(
        StudyTask(
          title: title,
          subject: _selectedSubject,
          minutes: minutes,
        ),
      );
      _titleController.clear();
      _minutesController.clear();
    });
  }

  int get _completedTasksCount =>
      _tasks.where((task) => task.isDone).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Planner'),
        centerTitle: true,
        leading: const Icon(Icons.school),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.insights),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Total tasks: ${_tasks.length} • Completed: $_completedTasksCount',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Task title',
                          hintText: 'Ex: Revise Flutter widgets',
                          prefixIcon: Icon(Icons.edit),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _minutesController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Minutes',
                                hintText: 'Ex: 30',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              isExpanded: true,
                              value: _selectedSubject,
                              decoration: const InputDecoration(
                                labelText: 'Subject',
                                border: OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: 'Flutter',
                                  child: Text('Flutter'),
                                ),
                                DropdownMenuItem(
                                  value: 'Operating Systems',
                                  child: Text('Operating Systems'),
                                ),
                                DropdownMenuItem(
                                  value: 'Networking',
                                  child: Text('Networking'),
                                ),
                                DropdownMenuItem(
                                  value: 'Algorithms',
                                  child: Text('Algorithms'),
                                ),
                              ],
                              onChanged: (value) {
                                if (value == null) return;
                                setState(() => _selectedSubject = value);
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text('Add Task'),
                          onPressed: _addTask,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _tasks.isEmpty
                    ? const Center(
                        child: Text(
                          'No tasks yet. Add your first study task!',
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _tasks.length,
                        itemBuilder: (context, index) {
                          final task = _tasks[index];

                          return Card(
                            child: ListTile(
                              leading: Checkbox(
                                value: task.isDone,
                                onChanged: (value) {
                                  setState(() {
                                    task.isDone = value ?? false;
                                  });
                                },
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                              subtitle: Text(
                                '${task.subject} • ${task.minutes} min',
                              ),
                              trailing: const Icon(Icons.timer),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
