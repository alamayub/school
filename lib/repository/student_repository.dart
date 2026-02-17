import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/student/student_model.dart';

class StudentInput {
  final String firstName;
  final String lastName;
  final DateTime dob;
  final String gender;
  final String phone;
  final String address;
  final int rollNo;

  StudentInput({
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.gender,
    required this.phone,
    required this.address,
    required this.rollNo,
  });

  StudentInput copyWith({
    String? firstName,
    String? lastName,
    DateTime? dob,
    String? gender,
    String? phone,
    String? address,
    int? rollNo,
  }) => StudentInput(
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    dob: dob ?? this.dob,
    gender: gender ?? this.gender,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    rollNo: rollNo ?? this.rollNo,
  );
}

class StudentRepository {
  final AppDatabase db;

  StudentRepository(this.db);

  int _extractStartYear(String academicYearName) {
    return int.parse(academicYearName.split('-').first);
  }

  Future<String> _generateRegistrationNo(String academicYearName) async {
    final startYear = _extractStartYear(academicYearName);

    // Find latest registration starting with that year
    final query = db.select(db.students)
      ..where((tbl) => tbl.registrationNo.like('$startYear%'))
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.registrationNo)])
      ..limit(1);

    final lastStudent = await query.getSingleOrNull();

    int nextSequence = 1;

    if (lastStudent != null) {
      final lastReg = lastStudent.registrationNo;
      final lastSeq = int.parse(lastReg.substring(4));
      nextSequence = lastSeq + 1;
    }

    final padded = nextSequence.toString().padLeft(4, '0');

    return "$startYear$padded";
  }

  Future<void> admitStudent({
    required String firstName,
    required String? lastName,
    required DateTime dob,
    required String gender,
    required String? phone,
    required String? address,
    required int academicYearId,
    required String academicYearName,
    required int yearClassId,
    required int sectionId,
    required int rollNo,
  }) async {
    await db.transaction(() async {
      final registrationNo = await _generateRegistrationNo(academicYearName);

      final studentId = await db
          .into(db.students)
          .insert(
            StudentsCompanion.insert(
              registrationNo: registrationNo,
              firstName: firstName,
              lastName: Value(lastName),
              dob: dob,
              gender: gender,
              phone: Value(phone),
              address: Value(address),
            ),
          );

      await db
          .into(db.studentEnrollments)
          .insert(
            StudentEnrollmentsCompanion.insert(
              studentId: studentId,
              academicYearId: academicYearId,
              yearClassId: yearClassId,
              sectionId: sectionId,
              rollNo: rollNo,
            ),
          );
    });
  }

  Future<void> bulkAdmitStudents({
    required List<StudentInput> students,
    required int academicYearId,
    required int yearClassId,
    required int sectionId,
  }) async {
    await db.transaction(() async {
      final yearQuery = db.select(db.academicYears)
        ..where((tbl) => tbl.id.equals(academicYearId));

      final year = await yearQuery.getSingleOrNull();
      if (year == null) {
        throw Exception("Academic year not found");
      }
      final startYear = _extractStartYear(year.name);

      // Get last used sequence once
      final query = db.select(db.students)
        ..where((tbl) => tbl.registrationNo.like('$startYear%'))
        ..orderBy([(tbl) => OrderingTerm.desc(tbl.registrationNo)])
        ..limit(1);

      final lastStudent = await query.getSingleOrNull();

      int sequence = 1;

      if (lastStudent != null) {
        sequence = int.parse(lastStudent.registrationNo.substring(4)) + 1;
      }

      for (final student in students) {
        final padded = sequence.toString().padLeft(4, '0');
        final registrationNo = "$startYear$padded";

        final studentId = await db
            .into(db.students)
            .insert(
              StudentsCompanion.insert(
                registrationNo: registrationNo,
                firstName: student.firstName,
                lastName: Value(student.lastName),
                dob: student.dob,
                gender: student.gender,
                phone: Value(student.phone),
                address: Value(student.address),
              ),
            );

        await db
            .into(db.studentEnrollments)
            .insert(
              StudentEnrollmentsCompanion.insert(
                studentId: studentId,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                sectionId: sectionId,
                rollNo: student.rollNo,
              ),
            );

        sequence++;
      }
    });
  }

  Stream<List<StudentListModel>> watchStudents({
    String? search,
    int? academicYearId,
    int? classId,
    int? sectionId,
  }) {
    final query = db.select(db.studentEnrollments).join([
      innerJoin(
        db.students,
        db.students.id.equalsExp(db.studentEnrollments.studentId),
      ),
      innerJoin(
        db.academicYears,
        db.academicYears.id.equalsExp(db.studentEnrollments.academicYearId),
      ),
      innerJoin(
        db.yearClasses,
        db.yearClasses.id.equalsExp(db.studentEnrollments.yearClassId),
      ),
      innerJoin(
        db.sections,
        db.sections.id.equalsExp(db.studentEnrollments.sectionId),
      ),
    ]);

    if (academicYearId != null) {
      query.where(db.studentEnrollments.academicYearId.equals(academicYearId));
    }

    if (classId != null) {
      query.where(db.studentEnrollments.yearClassId.equals(classId));
    }

    if (sectionId != null) {
      query.where(db.studentEnrollments.sectionId.equals(sectionId));
    }

    if (search != null && search.isNotEmpty) {
      query.where(
        db.students.firstName.like('%$search%') |
            db.students.lastName.like('%$search%') |
            db.students.registrationNo.like('%$search%'),
      );
    }

    return query.watch().map((rows) {
      return rows.map((row) {
        final student = row.readTable(db.students);
        final enrollment = row.readTable(db.studentEnrollments);
        final year = row.readTable(db.academicYears);
        final section = row.readTable(db.sections);

        return StudentListModel(
          studentId: student.id,
          registrationNo: student.registrationNo,
          name: "${student.firstName} ${student.lastName ?? ''}",
          academicYear: year.name,
          rollNo: enrollment.rollNo,
          sectionName: section.name,
        );
      }).toList();
    });
  }

  Future<void> promoteClass({
    required int currentAcademicYearId,
    required int nextAcademicYearId,
    required int currentClassId,
    required int nextClassId,
  }) async {
    await db.transaction(() async {
      final students =
          await (db.select(db.studentEnrollments)..where(
                (tbl) =>
                    tbl.academicYearId.equals(currentAcademicYearId) &
                    tbl.yearClassId.equals(currentClassId),
              ))
              .get();

      for (final enrollment in students) {
        // Insert new enrollment
        await db
            .into(db.studentEnrollments)
            .insert(
              StudentEnrollmentsCompanion.insert(
                studentId: enrollment.studentId,
                academicYearId: nextAcademicYearId,
                yearClassId: nextClassId,
                sectionId: enrollment.sectionId,
                rollNo: enrollment.rollNo,
              ),
            );

        // Mark old as promoted
        await (db.update(db.studentEnrollments)
              ..where((tbl) => tbl.id.equals(enrollment.id)))
            .write(const StudentEnrollmentsCompanion(isPromoted: Value(true)));
      }
    });
  }
}
