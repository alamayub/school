import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/master_provider.dart';
import '../../widgets/inputs/dataview_widget.dart';
import 'add_update_master_class.dart';

class MasterClassesWidget extends HookConsumerWidget {
  const MasterClassesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchClass = useState("");
    final repo = ref.read(masterRepositoryProvider);
    return Column(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: Text(
                  'Classes',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              ElevatedButton(
                onPressed: () =>
                    context.showAppBottomSheet(const AddUpdateMasterClass()),
                child: const Text("Add"),
              ),
            ],
          ),
        ),

        Expanded(
          child: DataViewWidget(
            provider: masterClassesProvider,
            dataBuilder: (classes) {
              final filtered = classes
                  .where(
                    (c) => c.name.toLowerCase().contains(
                      searchClass.value.toLowerCase(),
                    ),
                  )
                  .toList();
              if (filtered.isEmpty) {
                return const Center(child: Text("No classes found"));
              }

              return ListView.builder(
                itemCount: filtered.length,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (_, index) {
                  final c = filtered[index];
                  return ListTile(
                    dense: true,
                    title: Text(c.name),
                    subtitle: Text(c.isActive ? "Active" : "Inactive"),
                    trailing: context.popupMenuButton(
                      items: {
                        0: c.isActive ? "Deactivate" : "Activate",
                        1: "Delete",
                      },
                      onSelected: (x) async {
                        switch (x) {
                          case 0:
                            await repo.changeStatusMasterClass(c.id);
                            context.showSnackbar("Class status changed.");
                            break;
                          case 1:
                            final used = await repo.isClassUsed(c.id);
                            if (used) {
                              context.showSnackbar(
                                "Cannot delete. Class already used.",
                                type: -1,
                              );
                              return;
                            }
                            final res = await context.showGenericDialog(
                              title: "Delete Class",
                              content:
                                  "Are you sure you want to delete this class?",
                            );
                            if (res == true) {
                              await repo.deleteMasterClass(c.id);
                              context.showSnackbar(
                                "Class deleted successfully.",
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
