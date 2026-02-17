import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../config/extensions.dart';
import '../../models/student/student_filter.dart';
import '../../models/student/student_model.dart';
import '../../providers/student_provider.dart';
import '../generic/generic_table.dart';
import '../inputs/dataview_widget.dart';
import '../inputs/select_acad_year.dart';
import '../inputs/select_class.dart';
import '../inputs/select_section.dart';

class StudentsList extends HookWidget {
  const StudentsList({super.key});

  @override
  Widget build(BuildContext context) {
    final yearId = useState<int?>(null);
    final classId = useState<int?>(null);
    final sectionId = useState<int?>(null);
    return Column(
      spacing: 12,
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
                  classId: classId.value,
                  value: sectionId.value,
                  onChanged: (val) => sectionId.value = val,
                ),
              ),
          ],
        ),
        Expanded(
          child: DataViewWidget(
            provider: studentListProvider(
              StudentFilter(
                academicYearId: yearId.value,
                classId: classId.value,
                sectionId: sectionId.value,
              ),
            ),
            dataBuilder: (students) {
              return GenericTable<StudentListModel>(
                columns: const [
                  TableColumn(label: "Registration No"),
                  TableColumn(label: "Name"),
                  TableColumn(label: "Acad Year"),
                  TableColumn(label: "Section"),
                  TableColumn(label: "Roll No"),
                ],
                data: students,
                cellBuilder: (item) => [
                  Text(item.registrationNo),
                  Text(item.name),
                  Text(item.academicYear),
                  Text(item.sectionName),
                  Text(item.rollNo.toString()),
                ],
                actionBuilder: (item) => context.popupMenuButton(
                  items: {0: "Edit", 1: "Delete"},
                  onSelected: (x) {
                    context.showSnackbar('feature not implemented');
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
