class StudentLedgerModel {
  final int id;
  final String feeType;
  final String? month;
  final double total;
  final double paid;
  final double due;

  StudentLedgerModel({
    required this.id,
    required this.feeType,
    required this.total,
    required this.paid,
    required this.due,
    this.month,
  });
}
