class TimetableUpdate {
  final String message;
  final DateTime timestamp;

  TimetableUpdate({required this.message, required this.timestamp});

  Map<String, dynamic> toJson() => {
        'message': message,
        'timestamp': timestamp.toIso8601String(),
      };

  factory TimetableUpdate.fromJson(Map<String, dynamic> json) =>
      TimetableUpdate(
        message: json['message'],
        timestamp: DateTime.parse(json['timestamp']),
      );
}