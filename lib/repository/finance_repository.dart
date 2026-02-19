import 'dart:developer';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/finance/fee_structure_model.dart';
import '../models/finance/student_fee_report_model.dart';
import '../models/finance/student_ledger_model.dart';

class FinanceRepository {
  final AppDatabase db;

  FinanceRepository(this.db);

  // CREATE FEE TYPE
  Future<void> createFeeType(String name) async {
    final trimmed = name.trim();

    if (trimmed.isEmpty) {
      throw Exception("Fee type name cannot be empty");
    }

    // Prevent duplicate names
    final existing = await (db.select(
      db.feeTypes,
    )..where((tbl) => tbl.name.equals(trimmed))).getSingleOrNull();

    if (existing != null) {
      throw Exception("Fee type already exists");
    }

    await db.into(db.feeTypes).insert(FeeTypesCompanion.insert(name: trimmed));
  }

  // fee type list
  Stream<List<FeeTypesData>> feeTypeListData() {
    return (db.select(
      db.feeTypes,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.name)])).watch();
  }

  // fee structure list
  Stream<List<FeeStructuresData>> feeStructureList() {
    return db.select(db.feeStructures).watch();
  }

  // create fee structure
  Future<void> createFeeStructure({
    required int academicYearId,
    required int yearClassId,
    required int feeTypeId,
    required double amount,
    required bool isMonthly,
    int? month,
  }) async {
    // Prevent duplicate structure
    final existing =
        await (db.select(db.feeStructures)..where(
              (tbl) =>
                  tbl.academicYearId.equals(academicYearId) &
                  tbl.yearClassId.equals(yearClassId) &
                  tbl.feeTypeId.equals(feeTypeId),
            ))
            .getSingleOrNull();

    if (existing != null) {
      throw Exception("Fee structure already exists for this class & fee type");
    }

    await db
        .into(db.feeStructures)
        .insert(
          FeeStructuresCompanion.insert(
            academicYearId: academicYearId,
            yearClassId: yearClassId,
            feeTypeId: feeTypeId,
            amount: amount,
            isMonthly: Value(isMonthly),
            month: Value(month),
          ),
        );
  }

  // generate receipt number
  Future<String> _generateReceiptNo() async {
    final year = DateTime.now().year;

    final last =
        await (db.select(db.receipts)
              ..where((t) => t.receiptNo.like('RCPT$year%'))
              ..orderBy([(t) => OrderingTerm.desc(t.receiptNo)])
              ..limit(1))
            .getSingleOrNull();

    int seq = 1;

    if (last != null) {
      seq = int.parse(last.receiptNo.substring(8)) + 1;
    }

    return "RCPT$year${seq.toString().padLeft(4, '0')}";
  }

  // pay fee
  Future<void> payFee({
    required int studentFeeId,
    required double amount,
    required String paymentMode,
  }) async {
    await db.transaction(() async {
      final fee = await (db.select(
        db.studentFees,
      )..where((t) => t.id.equals(studentFeeId))).getSingle();

      if (fee.paidAmount + amount > fee.totalAmount) {
        throw Exception("Overpayment not allowed");
      }

      final receiptNo = await _generateReceiptNo();

      final receiptId = await db
          .into(db.receipts)
          .insert(
            ReceiptsCompanion.insert(
              receiptNo: receiptNo,
              studentId: fee.studentId,
              totalAmount: amount,
            ),
          );

      await db
          .into(db.feeTransactions)
          .insert(
            FeeTransactionsCompanion.insert(
              studentFeeId: studentFeeId,
              receiptId: receiptId,
              amount: amount,
              paymentMode: paymentMode,
            ),
          );

      await (db.update(
        db.studentFees,
      )..where((t) => t.id.equals(studentFeeId))).write(
        StudentFeesCompanion(paidAmount: Value(fee.paidAmount + amount)),
      );
    });
  }

  Stream<List<FeeStructureModel>> watchFeeStructures() {
    final query = db.select(db.feeStructures).join([
      innerJoin(
        db.academicYears,
        db.academicYears.id.equalsExp(db.feeStructures.academicYearId),
      ),
      innerJoin(
        db.yearClasses,
        db.yearClasses.id.equalsExp(db.feeStructures.yearClassId),
      ),
      innerJoin(
        db.masterClasses,
        db.masterClasses.id.equalsExp(db.yearClasses.masterClassId),
      ),
      innerJoin(
        db.feeTypes,
        db.feeTypes.id.equalsExp(db.feeStructures.feeTypeId),
      ),
    ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final structure = row.readTable(db.feeStructures);
        final year = row.readTable(db.academicYears);
        final masterClass = row.readTable(db.masterClasses);
        final feeType = row.readTable(db.feeTypes);

        return FeeStructureModel(
          id: structure.id,
          academicYear: year.name,
          className: masterClass.name,
          feeType: feeType.name,
          amount: structure.amount,
          isMonthly: structure.isMonthly,
          months: structure.month,
        );
      }).toList();
    });
  }

  // get total collection
  Future<double> getTotalCollection() async {
    final result = await db
        .customSelect("SELECT SUM(amount) as total FROM fee_transactions")
        .getSingle();

    log('getTotalCollection: ${result.data}');

    return (result.data["total"] ?? 0) as double;
  }

  // get total due fees
  Future<double> getTotalFeeDue() async {
    final result = await db.customSelect("""
      SELECT SUM(total_amount - paid_amount) as due
      FROM student_fees
    """).getSingle();

    log('getTotalFeeDue: ${result.data}');

    return (result.data["due"] ?? 0) as double;
  }

  // get total salary paid
  Future<double> getTotalSalaryPaid() async {
    final result = await db
        .customSelect("SELECT SUM(amount) as total FROM salary_payments")
        .getSingle();

    log('getTotalSalaryPaid: ${result.data}');

    return (result.data["total"] ?? 0) as double;
  }

  // get student ledger
  Stream<List<StudentLedgerModel>> watchStudentLedger(int studentId) {
    final query = db.select(db.studentFees).join([
      innerJoin(
        db.feeTypes,
        db.feeTypes.id.equalsExp(db.studentFees.feeTypeId),
      ),
    ])..where(db.studentFees.studentId.equals(studentId));

    return query.watch().map((rows) {
      return rows.map((row) {
        final fee = row.readTable(db.studentFees);
        final feeType = row.readTable(db.feeTypes);

        final due = fee.totalAmount - fee.paidAmount;

        return StudentLedgerModel(
          id: fee.id,
          feeType: feeType.name,
          month: fee.month,
          total: fee.totalAmount,
          paid: fee.paidAmount,
          due: due,
        );
      }).toList();
    });
  }

  Stream<List<StudentFeeReportModel>> watchStudentFeeReport({
    int? academicYearId,
    int? yearClassId,
    int? month,
    bool? isPaid,
  }) {
    log('ACADEMIC YEAR: $academicYearId, $yearClassId, $month, $isPaid');
    final query = db.select(db.studentFees).join([
      // Student
      innerJoin(
        db.students,
        db.students.id.equalsExp(db.studentFees.studentId),
      ),

      // Enrollment (CRITICAL FIX)
      innerJoin(
        db.studentEnrollments,
        db.studentEnrollments.studentId.equalsExp(db.students.id),
      ),

      // YearClass
      innerJoin(
        db.yearClasses,
        db.yearClasses.id.equalsExp(db.studentEnrollments.yearClassId),
      ),

      // MasterClass
      innerJoin(
        db.masterClasses,
        db.masterClasses.id.equalsExp(db.yearClasses.masterClassId),
      ),

      // AcademicYear
      innerJoin(
        db.academicYears,
        db.academicYears.id.equalsExp(db.studentEnrollments.academicYearId),
      ),

      // FeeType
      innerJoin(
        db.feeTypes,
        db.feeTypes.id.equalsExp(db.studentFees.feeTypeId),
      ),
    ]);
    // ONLY ACTIVE ENROLLMENT
    // ..where(db.studentEnrollments.isActive.equals(true));

    // FILTERS

    if (academicYearId != null) {
      query.where(db.studentEnrollments.academicYearId.equals(academicYearId));
    }

    if (yearClassId != null) {
      query.where(db.studentEnrollments.yearClassId.equals(yearClassId));
    }

    if (month != null) {
      query.where(db.studentFees.month.equals(month));
    }
    log('QUERY: $query');

    return query.watch().map((rows) {
      log('ROW: ${rows.length}');
      return rows
          .map((row) {
            final fee = row.readTable(db.studentFees);
            final student = row.readTable(db.students);
            final masterClass = row.readTable(db.masterClasses);
            final academicYear = row.readTable(db.academicYears);
            final feeType = row.readTable(db.feeTypes);

            final due = fee.totalAmount - fee.paidAmount;

            // Paid / Pending filter
            if (isPaid != null) {
              if (isPaid && due > 0) return null;
              if (!isPaid && due <= 0) return null;
            }

            return StudentFeeReportModel(
              studentId: student.id,
              studentName: student.firstName + (student.lastName ?? ''),
              academicYear: academicYear.name,
              className: masterClass.name,
              feeType: feeType.name,
              total: fee.totalAmount,
              paid: fee.paidAmount,
              due: due,
              month: fee.month,
            );
          })
          .whereType<StudentFeeReportModel>()
          .toList();
    });
  }

  // generate receipt pdf
  // Future<void> generateReceiptPdf({
  //   required String schoolName,
  //   required String receiptNo,
  //   required String studentName,
  //   required String regNo,
  //   required double amount,
  // }) async {
  //   final pdf = pw.Document();

  //   pdf.addPage(
  //     pw.Page(
  //       build: (context) => pw.Column(
  //         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //         children: [
  //           pw.Text(schoolName, style: pw.TextStyle(fontSize: 20)),
  //           pw.SizedBox(height: 20),
  //           pw.Text("Receipt No: $receiptNo"),
  //           pw.Text("Student: $studentName"),
  //           pw.Text("Registration: $regNo"),
  //           pw.Text("Amount Paid: ₹$amount"),
  //           pw.SizedBox(height: 20),
  //           pw.Text("Signature"),
  //         ],
  //       ),
  //     ),
  //   );

  //   await Printing.layoutPdf(onLayout: (format) => pdf.save());
  // }

  Future<void> generateMonthlyFees() async {
    final now = DateTime.now();
    final currentMonth = now.month;

    final activeYear = await (db.select(
      db.academicYears,
    )..where((tbl) => tbl.isActive.equals(true))).getSingleOrNull();

    if (activeYear == null) return;

    final enrollments = await (db.select(
      db.studentEnrollments,
    )..where((tbl) => tbl.academicYearId.equals(activeYear.id))).get();

    for (final enrollment in enrollments) {
      final structures =
          await (db.select(db.feeStructures)..where(
                (tbl) =>
                    tbl.academicYearId.equals(activeYear.id) &
                    tbl.yearClassId.equals(enrollment.yearClassId) &
                    tbl.isMonthly.equals(true),
              ))
              .get();

      for (final structure in structures) {
        await db
            .into(db.studentFees)
            .insertOnConflictUpdate(
              StudentFeesCompanion.insert(
                studentId: enrollment.studentId,
                academicYearId: activeYear.id,
                yearClassId: enrollment.yearClassId,
                feeTypeId: structure.feeTypeId,
                month: Value(currentMonth),
                totalAmount: structure.amount,
              ),
            );
      }
    }
  }
}
