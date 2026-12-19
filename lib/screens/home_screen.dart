import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/summary_card.dart';
import '../widgets/task_card.dart';
import '../widgets/upcoming_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Tasks are stored in memory only (they reset when the app restarts).
  final List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;

  @override
  void initState() {
    super.initState();
    _tasks.addAll(_sampleTasks());
  }

  /// Sample data so the dashboard is not empty on first launch.
  List<Task> _sampleTasks() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return [
      Task(
        id: 'sample-1',
        title: 'Finish Flutter lab report',
        subject: 'Mobile Computing',
        deadline: today.add(const Duration(days: 1)),
      ),
      Task(
        id: 'sample-2',
        title: 'Revise calculus chapter 5',
        subject: 'Mathematics',
        deadline: today.add(const Duration(days: 3)),
      ),
      Task(
        id: 'sample-3',
        title: 'Read database normalization notes',
        subject: 'Databases',
        deadline: today.add(const Duration(days: 6)),
      ),
      Task(
        id: 'sample-4',
        title: 'Submit English essay draft',
        subject: 'English',
        deadline: today.subtract(const Duration(days: 1)),
        isCompleted: true,
      ),
    ];
  }

  // ----- Statistics (recalculated on every build, so they are always fresh) -----
  int get _total => _tasks.length;
  int get _completed => _tasks.where((t) => t.isCompleted).length;
  int get _pending => _total - _completed;

  List<Task> get _upcoming {
    final list = _tasks.where((t) => !t.isCompleted).toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
    return list.take(3).toList();
  }

  List<Task> get _visibleTasks {
    switch (_filter) {
      case TaskFilter.pending:
        return _tasks.where((t) => !t.isCompleted).toList();
      case TaskFilter.completed:
        return _tasks.where((t) => t.isCompleted).toList();
      case TaskFilter.all:
        return List<Task>.from(_tasks);
    }
  }

  // ----- Actions -----
  Future<void> _openAddTask() async {
    final newTask = await showModalBottomSheet<Task>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => const AddTaskSheet(),
    );
    if (newTask != null) {
      setState(() => _tasks.insert(0, newTask));
    }
  }

  void _toggleTask(Task task) {
    setState(() => task.isCompleted = !task.isCompleted);
  }

  void _deleteTask(Task task) {
    final index = _tasks.indexOf(task);
    if (index < 0) return;
    setState(() => _tasks.removeAt(index));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${task.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            textColor: const Color(0xFF8AB4F8),
            onPressed: () {
              setState(
                () => _tasks.insert(math.min(index, _tasks.length), task),
              );
            },
          ),
        ),
      );
  }

  // ----- UI -----
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddTask,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Task',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Centre the content on wide screens (web / desktop).
            const maxContentWidth = 860.0;
            final sidePadding = math.max(
              20.0,
              (constraints.maxWidth - maxContentWidth) / 2,
            );

            return ListView(
              padding: EdgeInsets.fromLTRB(sidePadding, 20, sidePadding, 110),
              children: [
                const _Header(),
                const SizedBox(height: 24),
                Text(
                  'Welcome to StudyMate!',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  _pending == 0
                      ? 'Everything is done. Enjoy the free time.'
                      : 'You have $_pending ${_pending == 1 ? 'task' : 'tasks'} left to finish.',
                  style: const TextStyle(color: AppColors.muted, fontSize: 15),
                ),
                const SizedBox(height: 20),
                SummaryCard(
                  total: _total,
                  completed: _completed,
                  pending: _pending,
                ),
                const SizedBox(height: 28),
                const _SectionTitle('Coming up'),
                const SizedBox(height: 12),
                if (_upcoming.isEmpty)
                  const _EmptyMessage(
                    icon: Icons.celebration_rounded,
                    text: 'You are all caught up. No upcoming tasks.',
                  )
                else
                  for (final task in _upcoming) ...[
                    UpcomingTile(task: task),
                    const SizedBox(height: 10),
                  ],
                const SizedBox(height: 18),
                _SectionTitle('My tasks', trailing: '${_visibleTasks.length}'),
                const SizedBox(height: 12),
                _FilterBar(
                  selected: _filter,
                  total: _total,
                  pending: _pending,
                  completed: _completed,
                  onSelected: (f) => setState(() => _filter = f),
                ),
                const SizedBox(height: 14),
                if (_visibleTasks.isEmpty)
                  _EmptyMessage(icon: Icons.inbox_rounded, text: _emptyText)
                else
                  for (final task in _visibleTasks) ...[
                    TaskCard(
                      key: ValueKey(task.id),
                      task: task,
                      onToggle: () => _toggleTask(task),
                      onDelete: () => _deleteTask(task),
                    ),
                    const SizedBox(height: 12),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }

  String get _emptyText {
    switch (_filter) {
      case TaskFilter.pending:
        return 'No pending tasks. Nice work!';
      case TaskFilter.completed:
        return 'No completed tasks yet. Finish one to see it here.';
      case TaskFilter.all:
        return 'No tasks yet. Tap Add Task to create your first one.';
    }
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.school_rounded, color: Colors.white),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'StudyMate',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Organize your studies. Stay productive.',
                style: TextStyle(color: AppColors.muted, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.softBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              trailing!,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.selected,
    required this.total,
    required this.pending,
    required this.completed,
    required this.onSelected,
  });

  final TaskFilter selected;
  final int total;
  final int pending;
  final int completed;
  final ValueChanged<TaskFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _chip('All Tasks ($total)', TaskFilter.all),
        _chip('Pending ($pending)', TaskFilter.pending),
        _chip('Completed ($completed)', TaskFilter.completed),
      ],
    );
  }

  Widget _chip(String label, TaskFilter value) {
    final isSelected = selected == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      showCheckmark: false,
      onSelected: (_) => onSelected(value),
      selectedColor: AppColors.navy,
      backgroundColor: AppColors.white,
      side: const BorderSide(color: AppColors.border),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.navy,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: AppColors.accent),
          const SizedBox(height: 10),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
