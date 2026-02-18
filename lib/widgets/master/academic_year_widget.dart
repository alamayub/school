import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../config/extensions.dart';
import '../../providers/academic_year_provider.dart';
import '../inputs/dataview_widget.dart';
import 'add_update_academic_year.dart';

class AcademicYearWidget extends StatelessWidget {
  const AcademicYearWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final format = DateFormat('dd/MM/yyyy');

    return Scaffold(
      body: DataViewWidget(
        provider: academicYearsProvider,
        dataBuilder: (years) {
          if (years.isEmpty) {
            return const Center(child: Text("No academic years found"));
          }
          return ListView.builder(
            shrinkWrap: true,
            itemCount: years.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (_, index) {
              final year = years[index];
              final startDate = format.format(year.startDate);
              final endDate = format.format(year.endDate);

              return ListTile(
                dense: true,
                selected: year.isActive,
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: year.isActive ? Colors.green : Colors.red,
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
      ),
      floatingActionButton: context.fabTo(
        () => context.showAppBottomSheet(const AddUpdateAcademicYear()),
      ),
    );
  }
}
