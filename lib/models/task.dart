/// A single study task.
class Task {
  Task({
    required this.id,
    required this.title,
    required this.subject,
    required this.deadline,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String subject;
  final DateTime deadline;
  bool isCompleted;
}

/// The three filters shown above the task list.
enum TaskFilter { all, pending, completed }
