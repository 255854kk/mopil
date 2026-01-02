class Patient {
  final int id;
  final String name;
  final String gender;
  final String dob;
  final String continfo;

  Patient({
    required this.id,
    required this.name,
    required this.gender,
    required this.dob,
    required this.continfo,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'] as int,
      name: json['name']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      dob: json['dob']?.toString() ?? '',
      continfo: json['continfo']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'gender': gender,
      'dob': dob,
      'continfo': continfo,
    };
  }
}

