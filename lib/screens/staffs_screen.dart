import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../database/app_database.dart';
import '../providers/staffs_provider.dart';
import '../widgets/generic/generic_table.dart';
import '../widgets/inputs/dataview_widget.dart';
import '../widgets/staffs/add_update_staff.dart';

class StaffsScreen extends ConsumerWidget {
  const StaffsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: DataViewWidget(
        provider: staffsListProvider,
        dataBuilder: (staffs) {
          return GenericTable<StaffsData>(
            columns: const [
              TableColumn(label: 'Name'),
              TableColumn(label: 'Role'),
              TableColumn(label: 'Salary'),
              TableColumn(label: 'Phone'),
              TableColumn(label: 'Address'),
            ],
            data: staffs,
            cellBuilder: (item) => [
              Text(item.name),
              Text(item.roleId.toString()),
              Text(item.salary.toString()),
              Text(item.phone ?? '-'),
              Text(item.address ?? '-'),
            ],
            actionBuilder: (item) => context.popupMenuButton(
              items: {0: "Edit"},
              onSelected: (x) async {
                if (x == 0) {
                  context.showAppBottomSheet(AddUpdateStaff(staff: item));
                } else if (x == 1) {
                  final res = await context.showGenericDialog(
                    title: "Delete Staff",
                    content: "Are you sure you want to delete this staff?",
                  );
                  if (res == true) {
                    // context.read(staffsProvider.notifier).delete(item.id);
                  }
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: context.fabTo(
        () => context.showAppBottomSheet(const AddUpdateStaff()),
      ),
    );
  }
}

//
