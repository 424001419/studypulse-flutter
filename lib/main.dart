import 'package:flutter/material.dart';

void main() {
  runApp(const StudyPulseApp());
}

class StudyTask {
  final String id;
  final String title;
  final String subject;
  final String dueDate;
  final int studyMinutes;
  final bool isCompleted;

  const StudyTask({
    required this.id,
    required this.title,
    required this.subject,
    required this.dueDate,
    this.studyMinutes = 0,
    this.isCompleted = false,
  });

  StudyTask copyWith({
    String? id,
    String? title,
    String? subject,
    String? dueDate,
    int? studyMinutes,
    bool? isCompleted,
  }) {
    return StudyTask(
      id: id ?? this.id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      dueDate: dueDate ?? this.dueDate,
      studyMinutes: studyMinutes ?? this.studyMinutes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class StudyPulseApp extends StatelessWidget {
  const StudyPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color softBg = Color(0xFFF3F5F8);
    const Color surface = Color(0xFFFCFDFD);
    const Color primary = Color(0xFF2B6CB0);
    const Color secondary = Color(0xFF2F855A);
    const Color ink = Color(0xFF1E293B);

    return MaterialApp(
      title: 'StudyPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: softBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: secondary,
          surface: surface,
          onSurface: ink,
        ),
        cardTheme: CardThemeData(
          color: surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: primary, width: 1.8),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _authError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    setState(() => _authError = null);
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (password.length < 6) {
      setState(() {
        _authError = 'Password must be at least 6 characters long.';
      });
      return;
    }

    final displayName = email.split('@').first;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => DashboardScreen(studentLabel: displayName),
      ),
    );
  }

  void _continueAsGuest() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const DashboardScreen(studentLabel: 'Student Guest'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 28),
                const Icon(
                  Icons.menu_book_rounded,
                  size: 48,
                  color: Color(0xFF2B6CB0),
                ),
                const SizedBox(height: 12),
                const Text(
                  'StudyPulse',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Organize coursework, deadlines, and focused study sessions.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
                ),
                const SizedBox(height: 28),
                if (_authError != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEF4444)),
                    ),
                    child: Text(
                      _authError!,
                      style: const TextStyle(
                        color: Color(0xFF991B1B),
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Student Email',
                    hintText: 'name@university.edu',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (value) {
                    final text = (value ?? '').trim();
                    if (text.isEmpty) {
                      return 'Please enter your student email.';
                    }
                    if (!text.contains('@') || !text.contains('.')) {
                      return 'Enter a valid email address.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'At least 6 characters',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: _signIn,
                    child: const Text('Sign In'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: _continueAsGuest,
                    child: const Text('Continue in Local Student Mode'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  final String studentLabel;

  const DashboardScreen({super.key, required this.studentLabel});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _statusFilter = 'All';
  String _searchQuery = '';

  final List<StudyTask> _tasks = [
    const StudyTask(
      id: '1',
      title: 'Review Routing & Switching Lab Notes',
      subject: 'Networking',
      dueDate: 'Dec 15',
      studyMinutes: 45,
      isCompleted: false,
    ),
    const StudyTask(
      id: '2',
      title: 'Draft Project Report & UML Diagrams',
      subject: 'Software Eng',
      dueDate: 'Dec 16',
      studyMinutes: 60,
      isCompleted: true,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<StudyTask> get _filteredTasks {
    return _tasks.where((task) {
      final matchesStatus = switch (_statusFilter) {
        'Active' => !task.isCompleted,
        'Done' => task.isCompleted,
        _ => true,
      };
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          task.title.toLowerCase().contains(q) ||
          task.subject.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  Future<void> _openTaskForm({StudyTask? existing}) async {
    final result = await Navigator.of(context).push<StudyTask>(
      MaterialPageRoute(builder: (_) => TaskFormScreen(existingTask: existing)),
    );
    if (result == null) return;

    setState(() {
      final index = _tasks.indexWhere((t) => t.id == result.id);
      if (index >= 0) {
        _tasks[index] = result;
      } else {
        _tasks.insert(0, result);
      }
    });
  }

  Future<void> _openTaskDetail(StudyTask task) async {
    final action = await Navigator.of(context).push<_DetailResult>(
      MaterialPageRoute(builder: (_) => TaskDetailScreen(task: task)),
    );
    if (action == null) return;

    setState(() {
      if (action.deleted) {
        _tasks.removeWhere((t) => t.id == task.id);
      } else if (action.updatedTask != null) {
        final index = _tasks.indexWhere((t) => t.id == task.id);
        if (index >= 0) {
          _tasks[index] = action.updatedTask!;
        }
      }
    });
  }

  void _signOut() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final totalMinutes = _tasks.fold<int>(0, (sum, t) => sum + t.studyMinutes);
    final completedCount = _tasks.where((t) => t.isCompleted).length;
    final visibleTasks = _filteredTasks;

    return Scaffold(
      appBar: AppBar(
        title: Text('StudyPulse • ${widget.studentLabel}'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: _signOut,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openTaskForm(),
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(label: 'Tasks', value: '${_tasks.length}'),
                    _StatItem(label: 'Completed', value: '$completedCount'),
                    _StatItem(label: 'Study Mins', value: '$totalMinutes'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search by task or subject...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                        icon: const Icon(Icons.clear),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: ['All', 'Active', 'Done'].map((label) {
                final selected = _statusFilter == label;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: selected,
                    onSelected: (_) => setState(() => _statusFilter = label),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: visibleTasks.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.inbox_outlined,
                            size: 44,
                            color: Color(0xFF64748B),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'No matching study tasks found.',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                                _statusFilter = 'All';
                              });
                            },
                            child: const Text('Reset Filters'),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: visibleTasks.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final task = visibleTasks[index];
                        return Card(
                          child: ListTile(
                            onTap: () => _openTaskDetail(task),
                            leading: Checkbox(
                              value: task.isCompleted,
                              onChanged: (val) {
                                setState(() {
                                  final realIdx = _tasks.indexWhere(
                                    (t) => t.id == task.id,
                                  );
                                  if (realIdx >= 0) {
                                    _tasks[realIdx] = task.copyWith(
                                      isCompleted: val ?? false,
                                    );
                                  }
                                });
                              },
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            subtitle: Text(
                              '${task.subject} • Due ${task.dueDate} • ${task.studyMinutes}m',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2B6CB0),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
        ),
      ],
    );
  }
}

class TaskFormScreen extends StatefulWidget {
  final StudyTask? existingTask;

  const TaskFormScreen({super.key, this.existingTask});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _subjectController;
  late final TextEditingController _dueDateController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingTask?.title ?? '',
    );
    _subjectController = TextEditingController(
      text: widget.existingTask?.subject ?? '',
    );
    _dueDateController = TextEditingController(
      text: widget.existingTask?.dueDate ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final saved = StudyTask(
      id:
          widget.existingTask?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      subject: _subjectController.text.trim(),
      dueDate: _dueDateController.text.trim(),
      studyMinutes: widget.existingTask?.studyMinutes ?? 0,
      isCompleted: widget.existingTask?.isCompleted ?? false,
    );

    Navigator.of(context).pop(saved);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingTask != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Task' : 'Add Task')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  hintText: 'e.g., Practice SQL Joins',
                ),
                validator: (val) {
                  if ((val ?? '').trim().isEmpty) {
                    return 'Task title is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  labelText: 'Subject / Course',
                  hintText: 'e.g., Database Systems',
                ),
                validator: (val) {
                  if ((val ?? '').trim().isEmpty) {
                    return 'Subject name is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _dueDateController,
                decoration: const InputDecoration(
                  labelText: 'Due Date',
                  hintText: 'e.g., Dec 18',
                ),
                validator: (val) {
                  if ((val ?? '').trim().isEmpty) {
                    return 'Due date is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: _saveTask,
                  child: Text(isEditing ? 'Save Changes' : 'Create Task'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailResult {
  final StudyTask? updatedTask;
  final bool deleted;

  const _DetailResult({this.updatedTask, this.deleted = false});
}

class TaskDetailScreen extends StatefulWidget {
  final StudyTask task;

  const TaskDetailScreen({super.key, required this.task});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late StudyTask _currentTask;
  final TextEditingController _minutesController = TextEditingController(
    text: '25',
  );
  String? _minutesError;

  @override
  void initState() {
    super.initState();
    _currentTask = widget.task;
  }

  @override
  void dispose() {
    _minutesController.dispose();
    super.dispose();
  }

  void _logMinutes() {
    final parsed = int.tryParse(_minutesController.text.trim());
    if (parsed == null || parsed <= 0) {
      setState(() => _minutesError = 'Enter a positive number of minutes.');
      return;
    }

    setState(() {
      _minutesError = null;
      _currentTask = _currentTask.copyWith(
        studyMinutes: _currentTask.studyMinutes + parsed,
      );
    });
  }

  Future<void> _editTask() async {
    final edited = await Navigator.of(context).push<StudyTask>(
      MaterialPageRoute(
        builder: (_) => TaskFormScreen(existingTask: _currentTask),
      ),
    );
    if (edited != null) {
      setState(() => _currentTask = edited);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.of(context).pop(_DetailResult(updatedTask: _currentTask));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Task & Study Log'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(
                context,
              ).pop(_DetailResult(updatedTask: _currentTask));
            },
          ),
          actions: [
            IconButton(
              tooltip: 'Edit task',
              onPressed: _editTask,
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Delete task',
              onPressed: () {
                Navigator.of(context).pop(const _DetailResult(deleted: true));
              },
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _currentTask.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Subject: ${_currentTask.subject}'),
                      Text('Due Date: ${_currentTask.dueDate}'),
                      Text(
                        'Logged Study Time: ${_currentTask.studyMinutes} minutes',
                      ),
                      const SizedBox(height: 10),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Mark as Completed'),
                        value: _currentTask.isCompleted,
                        onChanged: (val) {
                          setState(() {
                            _currentTask = _currentTask.copyWith(
                              isCompleted: val,
                            );
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _minutesController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Add Study Minutes',
                  errorText: _minutesError,
                  prefixIcon: const Icon(Icons.timer_outlined),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 48,
                child: FilledButton.tonal(
                  onPressed: _logMinutes,
                  child: const Text('Log Study Session'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
