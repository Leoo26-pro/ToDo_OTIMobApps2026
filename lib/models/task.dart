class TaskItem {
    final String id;
    String title;
    String description;
    String date;
    String remainingDays;
    String priority;
    bool isCompleted;

    TaskItem ({
        required this.id,
        required this.title,
        required this.description,
        required this.date,
        required this.remainingDays,
        required this.priority,
        this.isCompleted = false,
    });
}