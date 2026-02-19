class FeeStructureModel {
  final int id;
  final String academicYear;
  final String className;
  final String feeType;
  final double amount;
  final bool isMonthly;
  final int? months;

  FeeStructureModel({
    required this.id,
    required this.academicYear,
    required this.className,
    required this.feeType,
    required this.amount,
    required this.isMonthly,
    this.months,
  });
}
