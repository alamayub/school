import 'package:flutter/material.dart';

import '../../config/extensions.dart';
import '../../models/finance/fee_structure_model.dart';
import '../../providers/finance_provider.dart';
import '../../widgets/finance/create_update_fee_structure.dart';
import '../../widgets/generic/generic_table.dart';
import '../../widgets/inputs/dataview_widget.dart';

class FeeStructureScreen extends StatelessWidget {
  const FeeStructureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DataViewWidget(
        provider: feeStructureStreamProvider,
        dataBuilder: (data) {
          return GenericTable<FeeStructureModel>(
            columns: const [
              TableColumn(label: 'AC Year'),
              TableColumn(label: 'Class'),
              TableColumn(label: 'Fee Type'),
              TableColumn(label: 'Amount'),
            ],
            data: data,
            cellBuilder: (item) => [
              Text(item.academicYear),
              Text(item.className),
              Text(item.feeType),
              Text(item.amount.toString()),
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
      floatingActionButton: context.fabTo(
        () => context.showAppBottomSheet(const CreateUpdateFeeStructure()),
      ),
    );
  }
}
