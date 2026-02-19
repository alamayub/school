import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/master_provider.dart';
import '../../widgets/inputs/dataview_widget.dart';
import 'add_update_master_subject.dart';

class MasterSubjectsWidget extends HookConsumerWidget {
  const MasterSubjectsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(masterRepositoryProvider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: DataViewWidget(
          provider: masterSubjectsProvider,
          dataBuilder: (subjects) {
            if (subjects.isEmpty) {
              return const Center(child: Text("No subjects found"));
            }
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: subjects
                  .map(
                    (e) => Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: context.softShadow,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Row(
                        spacing: 6,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${e.code} - ${e.name}',
                            style: context.text.bodySmall?.copyWith(
                              height: 1,
                              fontSize: 13,
                            ),
                          ),
                          context.popupMenuButton(
                            items: {
                              0: e.isActive ? "Deactivate" : "Activate",
                              1: "Delete",
                            },
                            onSelected: (x) async {
                              switch (x) {
                                case 0:
                                  await repo.changeStatusMasterSubject(e.id);
                                  context.showSnackbar(
                                    "Subject status changed.",
                                  );
                                  break;
                                case 1:
                                  final used = await repo.isSubjectUsed(e.id);
                                  if (used) {
                                    context.showSnackbar(
                                      "Cannot delete. Subject already used.",
                                      type: -1,
                                    );
                                    return;
                                  }
                                  final res = await context.showGenericDialog(
                                    title: "Delete Subject",
                                    content:
                                        "Are you sure you want to delete this subject?",
                                  );
                                  if (res == true) {
                                    await repo.deleteMasterSubject(e.id);
                                    context.showSnackbar(
                                      "Subject deleted successfully.",
                                    );
                                  }
                                default:
                              }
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
        () => context.showAppBottomSheet(const AddUpdateMasterSubject()),
      ),
    );
  }
}
