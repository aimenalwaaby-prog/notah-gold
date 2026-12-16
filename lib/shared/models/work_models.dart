class NoteItem {
  NoteItem({required this.title, required this.preview, this.pinned = false});
  final String title;
  final String preview;
  final bool pinned;
}

class TaskItem {
  TaskItem({required this.title, this.done = false, this.priority = 'متوسطة'});
  final String title;
  bool done;
  final String priority;
}
