import 'package:flutter/material.dart';

import '../../config/extensions.dart';

class TableColumn {
  final String label;

  const TableColumn({required this.label});
}

class GenericTable<T> extends StatelessWidget {
  final List<TableColumn> columns;
  final List<T> data;
  final List<Widget> Function(T item) cellBuilder;
  final Widget Function(T item)? actionBuilder;
  final String emptyMessage;

  const GenericTable({
    super.key,
    required this.columns,
    required this.data,
    required this.cellBuilder,
    this.actionBuilder,
    this.emptyMessage = "No data found",
  });

  @override
  Widget build(BuildContext context) {
    final allColumns = [
      const DataColumn(label: Text("#"), columnWidth: FixedColumnWidth(0)),
      ...columns.map((c) => DataColumn(label: Text(c.label))),
      if (actionBuilder != null)
        const DataColumn(
          label: Text("Actions"),
          columnWidth: FixedColumnWidth(22),
        ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: DataTable(
            columnSpacing: 8,
            horizontalMargin: 8,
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
            columns: allColumns,
            rows: data.isEmpty
                ? [
                    DataRow(
                      cells: List.generate(
                        allColumns.length,
                        (index) => index == 1
                            ? DataCell(Text(emptyMessage))
                            : const DataCell(SizedBox()),
                      ),
                    ),
                  ]
                : List.generate(data.length, (index) {
                    final item = data[index];
                    final cells = <DataCell>[
                      // 🔢 Auto index column
                      DataCell(Text('${index + 1}.')),

                      // 🔹 Dynamic cells
                      ...cellBuilder(item).map((widget) => DataCell(widget)),

                      // 🔹 Optional actions column
                      if (actionBuilder != null) DataCell(actionBuilder!(item)),
                    ];

                    return DataRow(cells: cells);
                  }),
          ),
        ),
      ),
    );
  }
}
