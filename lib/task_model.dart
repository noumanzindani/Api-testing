class TaskModel {
  final int id;
  final int userId;
  final int employerId;
  final String employer;
  final String jobTitle;
  final String? jobType;
  final String? jobCategory;
  final String? location;
  final String? supervisorContactNumber;
  final String? workingHours;
  final String? pay;
  final String? taskDateTime;
  final String? taskEndDateTime;
  final String? status;
  final String? notes;

  TaskModel({
    required this.id,
    required this.userId,
    required this.employerId,
    required this.employer,
    required this.jobTitle,
    this.jobType,
    this.jobCategory,
    this.location,
    this.supervisorContactNumber,
    this.workingHours,
    this.pay,
    this.taskDateTime,
    this.taskEndDateTime,
    this.status,
    this.notes,
  });

  // Factory method to parse JSON → TaskModel
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json["id"],
      userId: json["user_id"],
      employerId: json["employer_id"],
      employer: json["employer"] ?? "",
      jobTitle: json["job_title"] ?? "",
      jobType: json["job_type"],
      jobCategory: json["job_category"],
      location: json["location"],
      supervisorContactNumber: json["supervisor_contact_number"],
      workingHours: json["working_hours"],
      pay: json["pay"],
      taskDateTime: json["task_date_time"],
      taskEndDateTime: json["task_end_date_time"],
      status: json["status"],
      notes: json["notes"],
    );
  }

  // Convert TaskModel → JSON (for POST/PUT requests if needed)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "user_id": userId,
      "employer_id": employerId,
      "employer": employer,
      "job_title": jobTitle,
      "job_type": jobType,
      "job_category": jobCategory,
      "location": location,
      "supervisor_contact_number": supervisorContactNumber,
      "working_hours": workingHours,
      "pay": pay,
      "task_date_time": taskDateTime,
      "task_end_date_time": taskEndDateTime,
      "status": status,
      "notes": notes,
    };
  }
}
