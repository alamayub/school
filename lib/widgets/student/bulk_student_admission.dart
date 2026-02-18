import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/student_provider.dart';
import '../../repository/student_repository.dart';
import '../inputs/date_input.dart';
import '../inputs/select_acad_year.dart';
import '../inputs/select_class.dart';
import '../inputs/select_gender.dart';
import '../inputs/select_section.dart';
import '../inputs/text_input_widget.dart';

class BulkStudentAdmission extends HookConsumerWidget {
  const BulkStudentAdmission({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearId = useState<int?>(null);
    final classId = useState<int?>(null);
    final sectionId = useState<int?>(null);
    final students = useState<List<StudentInput>>([
      StudentInput(
        rollNo: 1,
        firstName: '',
        lastName: '',
        dob: DateTime.now(),
        gender: 'male',
        phone: '',
        address: '',
      ),
    ]);

    // ------------------- Helpers -------------------
    void updateStudent(int index, StudentInput newValue) {
      final updated = [...students.value];
      updated[index] = newValue;
      students.value = updated;
    }

    void addRow() {
      final last = students.value.last;
      if (last.firstName.trim().isEmpty ||
          last.lastName.trim().isEmpty ||
          last.phone.trim().isEmpty ||
          last.address.trim().isEmpty) {
        context.showSnackbar(
          'Please fill all fields of the last student before adding a new one',
          type: 0,
        );
        return;
      }

      students.value = [
        ...students.value,
        StudentInput(
          rollNo: last.rollNo + 1,
          firstName: '',
          lastName: '',
          dob: DateTime.now(),
          gender: 'male',
          phone: '',
          address: '',
        ),
      ];
    }

    void removeRow(int index) {
      final updated = [...students.value]..removeAt(index);
      students.value = updated;
    }

    DataCell textCell({
      required int index,
      required String value,
      required Function(String) onChanged,
      TextInputType keyboardType = TextInputType.text,
      required String hint,
    }) => DataCell(
      TextInputWidget(
        hintText: hint,
        initialValue: value,
        keyboardType: keyboardType,
        onChanged: onChanged,
      ),
    );

    DataCell genderCell(int index) {
      return DataCell(
        SelectGender(
          value: students.value[index].gender,
          onChanged: (val) {
            if (val != null) {
              updateStudent(index, students.value[index].copyWith(gender: val));
            }
          },
        ),
      );
    }

    Future<void> submit() async {
      if (yearId.value == null ||
          classId.value == null ||
          sectionId.value == null) {
        context.showSnackbar(
          'Please select academic year, class and section',
          type: 0,
        );
        return;
      }
      if (students.value.isEmpty) {
        context.showSnackbar('Please add at least one student', type: 0);
        return;
      }
      try {
        await ref
            .read(studentRepositoryProvider)
            .bulkAdmitStudents(
              students: students.value,
              academicYearId: yearId.value!,
              yearClassId: classId.value!,
              sectionId: sectionId.value!,
            );
        context.showSnackbar('Students admitted successfully');
        context.pop();
      } catch (e) {
        log('ERROR: ${e.toString()}');
        context.showSnackbar('Failed to admit students', type: -1);
      }
    }

    // ------------------- UI -------------------
    return Scaffold(
      appBar: AppBar(title: const Text('Bulk Student Admission')),
      body: Padding(
        padding: const EdgeInsets.all(16).copyWith(top: 8),
        child: Column(
          spacing: 12,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: SelectAcadYear(
                    value: yearId.value,
                    onChanged: (val) => yearId.value = val,
                  ),
                ),
                Expanded(
                  child: SelectClass(
                    value: classId.value,
                    onChanged: (val) {
                      classId.value = val;
                      sectionId.value = null;
                    },
                  ),
                ),
                if (classId.value != null)
                  Expanded(
                    child: SelectSection(
                      classId: classId.value!,
                      value: sectionId.value,
                      onChanged: (val) => sectionId.value = val,
                    ),
                  ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: DataTable(
                      columnSpacing: 8,
                      horizontalMargin: 8,
                      headingRowHeight: 44,
                      headingRowColor: WidgetStateProperty.all(
                        Colors.grey[200],
                      ),
                      headingTextStyle: context.text.labelMedium,
                      dataTextStyle: context.text.labelMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      columns: [
                        DataColumn(
                          label: Text("Roll No"),
                          columnWidth: FixedColumnWidth(40),
                        ),
                        const DataColumn(label: Text("F Name")),
                        const DataColumn(label: Text("L Name")),
                        const DataColumn(
                          label: Text("DOB"),
                          columnWidth: FixedColumnWidth(100),
                        ),
                        const DataColumn(
                          label: Text("Gender"),
                          columnWidth: FixedColumnWidth(90),
                        ),
                        const DataColumn(label: Text("Phone")),
                        const DataColumn(label: Text("Address")),
                        DataColumn(
                          label: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.add),
                            onPressed: addRow,
                          ),
                          columnWidth: FixedColumnWidth(30),
                        ),
                      ],
                      rows: List.generate(students.value.length, (index) {
                        final student = students.value[index];
                        return DataRow(
                          cells: [
                            textCell(
                              index: index,
                              hint: '1, 2, 3...',
                              value: student.rollNo.toString(),
                              keyboardType: TextInputType.number,
                              onChanged: (val) => updateStudent(
                                index,
                                student.copyWith(
                                  rollNo: int.tryParse(val) ?? 0,
                                ),
                              ),
                            ),
                            textCell(
                              index: index,
                              hint: 'Ravi, Ayub, ...',
                              value: student.firstName,
                              onChanged: (val) => updateStudent(
                                index,
                                student.copyWith(firstName: val),
                              ),
                            ),
                            textCell(
                              index: index,
                              hint: 'Kumar, Ahmed, ...',
                              value: student.lastName,
                              onChanged: (val) => updateStudent(
                                index,
                                student.copyWith(lastName: val),
                              ),
                            ),
                            DataCell(
                              DateInput(
                                label: '',
                                initialDate: student.dob,
                                onChanged: (date) => updateStudent(
                                  index,
                                  student.copyWith(dob: date),
                                ),
                              ),
                            ),
                            genderCell(index),
                            textCell(
                              index: index,
                              hint: '03001234567',
                              value: student.phone,
                              keyboardType: TextInputType.phone,
                              onChanged: (val) => updateStudent(
                                index,
                                student.copyWith(phone: val),
                              ),
                            ),
                            textCell(
                              index: index,
                              hint: 'House No, Street, City...',
                              value: student.address,
                              onChanged: (val) => updateStudent(
                                index,
                                student.copyWith(address: val),
                              ),
                            ),
                            DataCell(
                              students.value.length > 1
                                  ? IconButton(
                                      icon: const Icon(
                                        Icons.remove,
                                        color: Colors.red,
                                      ),
                                      onPressed: () => removeRow(index),
                                    )
                                  : const SizedBox(),
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        height: 64,
        child: ElevatedButton(onPressed: submit, child: const Text('Submit')),
      ),
    );
  }
}
