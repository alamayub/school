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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: DataViewWidget(
          provider: academicYearsProvider,
          dataBuilder: (years) {
            if (years.isEmpty) {
              return const Center(child: Text("No academic years found"));
            }

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: years
                  .map(
                    (e) => Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: context.softShadow,
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        spacing: 6,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            spacing: 3,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                e.name,
                                style: context.text.bodySmall?.copyWith(
                                  height: 1,
                                  fontSize: 13,
                                ),
                              ),

                              Text(
                                '${format.format(e.startDate)} - ${format.format(e.endDate)}',
                                style: context.text.labelSmall?.copyWith(
                                  height: 1,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          context.popupMenuButton(
                            items: {
                              0: e.isActive ? "Deactivate" : "Activate",
                              1: "Delete",
                            },
                            onSelected: (x) async {
                              // switch (x) {
                              //   case 0:
                              //     await repo.changeStatusMasterClass(e.id);
                              //     context.showSnackbar("Class status changed.");
                              //     break;
                              //   case 1:
                              //     final used = await repo.isClassUsed(e.id);
                              //     if (used) {
                              //       context.showSnackbar(
                              //         "Cannot delete. Class already used.",
                              //         type: -1,
                              //       );
                              //       return;
                              //     }
                              //     final res = await context.showGenericDialog(
                              //       title: "Delete Class",
                              //       content:
                              //           "Are you sure you want to delete this class?",
                              //     );
                              //     if (res == true) {
                              //       await repo.deleteMasterClass(e.id);
                              //       context.showSnackbar(
                              //         "Class deleted successfully.",
                              //       );
                              //     }
                              //   default:
                              // }
                            },
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ),
      floatingActionButton: context.fabTo(
        () => context.showAppBottomSheet(const AddUpdateAcademicYear()),
      ),
    );
  }
}
