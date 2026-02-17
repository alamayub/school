import 'package:flutter/material.dart';

import '../../config/extensions.dart';
import '../../providers/year_class_provider.dart';
import '../inputs/dataview_widget.dart';

class YearClassWidget extends StatelessWidget {
  const YearClassWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DataViewWidget(
      provider: yearClassListProvider,
      dataBuilder: (data) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          child: DataTable(
            columnSpacing: 8,
            dataRowMinHeight: 24,
            dataRowMaxHeight: 32,
            headingRowHeight: 36,
            headingRowColor: WidgetStateProperty.all(Colors.grey[200]),
            headingTextStyle: context.text.labelMedium,
            dataTextStyle: context.text.labelMedium?.copyWith(
              fontWeight: FontWeight.normal,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
            columns: [
              DataColumn(label: Text("#")),
              DataColumn(label: Text("Academic Year")),
              DataColumn(label: Text("Class")),
              DataColumn(label: Text("Sections")),
              DataColumn(label: Text("Subjects")),
            ],
            rows: data.isEmpty
                ? [
                    DataRow(
                      cells: [
                        DataCell.empty,
                        DataCell(Text("No data found")),
                        DataCell.empty,
                        DataCell.empty,
                        DataCell.empty,
                      ],
                    ),
                  ]
                : List.generate(
                    data.length,
                    (i) => DataRow(
                      cells: [
                        DataCell(Text('${i + 1}.')),
                        DataCell(Text(data[i].academicYearName)),
                        DataCell(Text(data[i].className)),
                        DataCell(
                          Text(data[i].sections.join(', ').toUpperCase()),
                        ),
                        DataCell(Text(data[i].subjects.join(', '))),
                      ],
                    ),
                  ).toList(),
          ),
        );
      },
    );
  }
}
