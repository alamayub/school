import 'package:flutter/material.dart';

import '../../providers/year_class_provider.dart';
import '../../repository/year_class_repository.dart';
import '../generic/generic_table.dart';
import '../inputs/dataview_widget.dart';

class YearClassWidget extends StatelessWidget {
  const YearClassWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DataViewWidget(
      provider: yearClassListProvider,
      dataBuilder: (data) {
        return GenericTable<YearClassView>(
          columns: const [
            TableColumn(label: "Acad Year"),
            TableColumn(label: "Class"),
            TableColumn(label: "Sections"),
            TableColumn(label: "Subjects"),
          ],
          data: data,
          cellBuilder: (item) => [
            Text(item.academicYearName),
            Text(item.className),
            Text(item.sections.join(', ').toUpperCase()),
            Text(item.subjects.join(', ')),
          ],
          // actionBuilder: (item) => Row(
          //   children: [
          //     IconButton(
          //       icon: const Icon(Icons.edit, size: 18),
          //       onPressed: () {},
          //     ),
          //     IconButton(
          //       icon: const Icon(Icons.delete, size: 18, color: Colors.red),
          //       onPressed: () {},
          //     ),
          //   ],
          // ),
        );
      },
    );
  }
}
