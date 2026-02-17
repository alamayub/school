import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../config/extensions.dart';
import '../../providers/academic_year_provider.dart';
import 'add_update_academic_year.dart';

class AcademicYearWidget extends HookConsumerWidget {
  const AcademicYearWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearsAsync = ref.watch(academicYearsProvider);
    final format = DateFormat('dd/MM/yyyy');
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Academic Years',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              ElevatedButton(
                onPressed: () =>
                    context.showAppBottomSheet(const AddUpdateAcademicYear()),
                child: const Text('Add'),
              ),
            ],
          ),
          Expanded(
            child: yearsAsync.when(
              data: (years) {
                if (years.isEmpty) {
                  return const Center(child: Text("No academic years found"));
                }
                return ListView.builder(
                  itemCount: years.length,
                  itemBuilder: (_, index) {
                    final year = years[index];
                    final startDate = format.format(year.startDate);
                    final endDate = format.format(year.endDate);

                    return ListTile(
                      dense: true,
                      selected: year.isActive,
                      leading: CircleAvatar(
                        radius: 18,
                        backgroundColor: year.isActive
                            ? Colors.green
                            : Colors.red,
                        child: Text('${index + 1}'),
                      ),

                      title: Text(year.name),
                      subtitle: Text("$startDate - $endDate"),
                      // trailing: context.popupMenuButton(
                      //   items: {
                      //     0: "Edit",
                      //     1: year.isActive ? "Deactivate" : "Activate",
                      //     2: "Delete",
                      //   },
                      //   onSelected: (val) {},
                      // ),
                    );
                  },
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text(e.toString()),
            ),
          ),
        ],
      ),
    );
  }
}
