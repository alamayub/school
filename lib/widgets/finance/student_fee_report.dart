import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:school/widgets/inputs/dataview_widget.dart';

import '../../config/enums.dart';
import '../../config/extensions.dart';
import '../../models/finance/student_fee_report_model.dart';
import '../../providers/finance_provider.dart';
import '../generic/generic_table.dart';
import '../inputs/select_acad_year.dart';
import '../inputs/select_class.dart';
import '../inputs/select_dropdown.dart';

class StudentFeeReport extends HookConsumerWidget {
  const StudentFeeReport({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedYear = useState<int?>(null);
    final selectedClass = useState<int?>(null);
    final selectedMonth = useState<int?>(null);
    final selectedStatus = useState<bool?>(null);

    final filter = FeeReportFilter(
      academicYearId: selectedYear.value,
      yearClassId: selectedClass.value,
      month: selectedMonth.value,
      isPaid: selectedStatus.value,
    );

    return Scaffold(
      body: Column(
        spacing: 12,
        children: [
          // FILTER BAR
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: SelectAcadYear(
                  value: selectedYear.value,
                  onChanged: (x) => selectedYear.value = x,
                ),
              ),
              Expanded(
                child: SelectClass(
                  value: selectedClass.value,
                  onChanged: (val) => selectedClass.value = val,
                ),
              ),
              Expanded(
                child: SelectDropdown<int>(
                  value: selectedMonth.value,
                  hint: "Select Month",
                  items: MonthEnum.values
                      .map(
                        (e) => DropdownItem<int>(
                          label: e.name.capitalize,
                          value: e.number,
                        ),
                      )
                      .toList(),
                  onChanged: (val) => selectedMonth.value = val,
                  validator: (val) =>
                      val == null ? "Please select value!" : null,
                ),
              ),
              Expanded(
                child: SelectDropdown<bool>(
                  value: selectedStatus.value,
                  hint: "Select Status",
                  items: [
                    DropdownItem<bool>(label: "Paid", value: true),
                    DropdownItem<bool>(label: "Pending", value: false),
                  ],
                  onChanged: (val) => selectedStatus.value = val,
                  validator: (val) =>
                      val == null ? "Please select value!" : null,
                ),
              ),
            ],
          ),

          // DATA TABLE
          Expanded(
            child: DataViewWidget(
              provider: studentFeeReportProvider(filter),
              dataBuilder: (list) {
                return GenericTable<StudentFeeReportModel>(
                  columns: const [
                    TableColumn(label: 'Name'),
                    TableColumn(label: 'AC Year'),
                    TableColumn(label: 'Class'),
                    TableColumn(label: 'Month'),
                    TableColumn(label: 'Type'),
                    TableColumn(label: 'Total'),
                    TableColumn(label: 'Paid'),
                    TableColumn(label: 'Due'),
                  ],
                  data: list,
                  cellBuilder: (item) => [
                    Text(item.academicYear),
                    Text(item.className),
                    Text(item.month?.toString() ?? '--'),
                    Text(item.feeType),
                    Text(item.total.toString()),
                    Text(item.paid.toString()),
                    Text(item.due.toString()),
                  ],
                  actionBuilder: (item) => context.popupMenuButton(
                    items: {0: "Edit"},
                    onSelected: (x) async {
                      // if (x == 0) {
                      //   context.showAppBottomSheet(AddUpdateStaff(staff: item));
                      // } else if (x == 1) {
                      //   final res = await context.showGenericDialog(
                      //     title: "Delete Staff",
                      //     content: "Are you sure you want to delete this staff?",
                      //   );
                      //   if (res == true) {
                      //     // context.read(staffsProvider.notifier).delete(item.id);
                      //   }
                      // }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
