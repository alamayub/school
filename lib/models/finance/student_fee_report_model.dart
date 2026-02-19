class StudentFeeReportModel {
  final int studentId;
  final String studentName;
  final String academicYear;
  final String className;
  final int? month;
  final String feeType;
  final double total;
  final double paid;
  final double due;

  StudentFeeReportModel({
    required this.studentId,
    required this.studentName,
    required this.academicYear,
    required this.className,
    required this.feeType,
    required this.total,
    required this.paid,
    required this.due,
    this.month,
  });
}
