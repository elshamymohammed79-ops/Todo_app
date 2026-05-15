class Task {
  final int? id;
  final String title;
  final String description;
  final String? imagePath;
  final DateTime? createdAt;

  Task({
    this.id,
    required this.title,
    required this.description,
    this.imagePath,
    this.createdAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    final createdRaw = json['created_at'] ?? json['createdAt'];
    final createdAt = _parseDate(createdRaw);
    final rawId = json['id'] ?? json['task_id'] ?? json['taskId'];
    return Task(
      id: rawId is int ? rawId : int.tryParse('$rawId'),
      title: (json['title'] ?? json['name'] ?? '').toString(),
      description: (json['description'] ?? json['description'] ?? '')
          .toString(),
      imagePath:
          json['image_path']?.toString() ?? json['imagePath']?.toString(),
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_path': imagePath,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  String get dateLabel {
    if (createdAt == null) return '--';
    return _formatDate(createdAt!);
  }

  String get timeLabel {
    if (createdAt == null) return '--';
    return _formatTime(createdAt!);
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      final parsed = DateTime.tryParse(value);
      if (parsed != null) return parsed;
    }
    return null;
  }

  static String _formatDate(DateTime date) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return "${date.day} ${months[date.month - 1]}, ${date.year}";
  }

  static String _formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final suffix = time.hour >= 12 ? "pm" : "am";
    return "$hour:$minute $suffix";
  }
}
