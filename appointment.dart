class Appointment {
  final int id;
  final int patientId;
  final int userId;
  final String date;
  final String time;
  final String status;
  final String note;

  Appointment({
    required this.id,
    required this.patientId,
    required this.userId,
    required this.date,
    required this.time,
    required this.status,
    required this.note,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'] as int,
      patientId: json['patient_id'] as int,
      userId: json['user_id'] as int,
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      note: json['note']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_id': patientId,
      'user_id': userId,
      'date': date,
      'time': time,
      'status': status,
      'note': note,
    };
  }
}

