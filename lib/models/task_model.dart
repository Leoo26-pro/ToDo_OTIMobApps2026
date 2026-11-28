class TaskItem {
    final String id;
    String title;
    String description;
    String priority;
    DateTime? dueDate;
    bool isCompleted;

    TaskItem({
        required this.id,
        required this.title,
        required this.description,
        required this.priority,
        this.dueDate,
        this.isCompleted = false,
    });

    factory TaskItem.fromJson(Map<String, dynamic> json) {
        return TaskItem(
            id: json['_id'] ?? '',
            title: json['title'] ?? '',
            description: json['description'] ?? '',
            priority: json['priority'] ?? 'Medium',
            dueDate: json['dueDate'] != null ? DateTime.tryParse(json['dueDate']) : null,
            isCompleted: json['isCompleted'] ?? false,
        );
    }

    String get date {
        if (dueDate == null) return 'Tanpa tanggal';
        return '${dueDate!.day}/${dueDate!.month}/${dueDate!.year}';
    }

    String get remainingDays {
        if (dueDate == null) return 'Tanpa tenggat';
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final target = DateTime(dueDate!.year, dueDate!.month, dueDate!.day);
        final diff = target.difference(today).inDays;

        if (diff < 0) return 'Terlewat ${diff.abs()} hari';
        if (diff == 0) return 'Hari ini';
        return 'Sisa $diff hari';
    }
}