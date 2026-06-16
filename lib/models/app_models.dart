enum DocStatus { missing, uploaded, reviewing, verified, rejected }
enum StudentStatus { incomplete, pending, complete, rejected }
enum AdmissionTrack { mandiri, prestasi, kerjasama, internasional }
enum SelectionStatus { lulus, cadangan, tidakLulus, pending }

class StudentScores {
  double exam;
  double report;
  double achievement;
  double finalScore;

  StudentScores({
    this.exam = 0,
    this.report = 0,
    this.achievement = 0,
    this.finalScore = 0,
  });

  Map<String, dynamic> toJson() => {
    'exam': exam,
    'report': report,
    'achievement': achievement,
    'finalScore': finalScore,
  };
}

class Account {
  final String name;
  final String email;
  final String role;
  final String tempId;
  final String? npm;
  final String? faculty;
  final String avatar;

  Account({
    required this.name,
    required this.email,
    required this.role,
    required this.tempId,
    this.npm,
    this.faculty,
    required this.avatar,
  });
}

class StudentRecord {
  final String tempId;
  String? npm;
  final String name;
  final String email;
  final String phone;
  final String faculty;
  final String program;
  final String registeredAt;
  StudentStatus status;
  final String avatar;
  int docsUploaded;
  final int docsTotal;
  
  // PMB Features
  AdmissionTrack track;
  SelectionStatus selectionStatus;
  StudentScores scores;
  int? ranking;

  StudentRecord({
    required this.tempId,
    this.npm,
    required this.name,
    required this.email,
    required this.phone,
    required this.faculty,
    required this.program,
    required this.registeredAt,
    this.status = StudentStatus.incomplete,
    required this.avatar,
    this.docsUploaded = 0,
    this.docsTotal = 7,
    required this.track,
    this.selectionStatus = SelectionStatus.pending,
    required this.scores,
    this.ranking,
  });
}

class RegistrationData {
  String fullName;
  String nik;
  String city;
  String dob;
  String gender;
  String address;
  String? phone;
  String faculty;
  String major;
  String intake;
  String shift;
  String schoolName;
  String schoolCity;
  String graduationYear;
  String gpa;
  String? submittedAt;

  RegistrationData({
    required this.fullName,
    required this.nik,
    required this.city,
    required this.dob,
    required this.gender,
    required this.address,
    this.phone,
    required this.faculty,
    required this.major,
    required this.intake,
    required this.shift,
    required this.schoolName,
    required this.schoolCity,
    required this.graduationYear,
    required this.gpa,
    this.submittedAt,
  });
}

class AuditLog {
  final String timestamp;
  final String message;
  final String type; // success, info, warning, danger
  final dynamic icon;

  AuditLog({
    required this.timestamp,
    required this.message,
    required this.type,
    this.icon,
  });
}
