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
    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: Text(
                'Subjects',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            ElevatedButton(
              onPressed: () =>
                  context.showAppBottomSheet(const AddUpdateMasterSubject()),
              child: const Text("Add"),
            ),
          ],
        ),

        Expanded(
          child: DataViewWidget(
            provider: masterSubjectsProvider,
            dataBuilder: (subjects) {
              if (subjects.isEmpty) {
                return const Center(child: Text("No subjects found"));
              }
              return ListView.builder(
                itemCount: subjects.length,
                itemBuilder: (_, index) {
                  final s = subjects[index];
                  return ListTile(
                    dense: true,
                    title: Text(s.name),
                    subtitle: Text(s.isActive ? "Active" : "Inactive"),
                    trailing: context.popupMenuButton(
                      items: {
                        0: s.isActive ? "Deactivate" : "Activate",
                        1: "Delete",
                      },
                      onSelected: (x) async {
                        switch (x) {
                          case 0:
                            await repo.changeStatusMasterSubject(s.id);
                            context.showSnackbar("Subject status changed.");
                            break;
                          case 1:
                            final used = await repo.isSubjectUsed(s.id);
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
                              await repo.deleteMasterSubject(s.id);
                              context.showSnackbar(
                                "Subject deleted successfully.",
                              );
                            }
                          default:
                        }
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
