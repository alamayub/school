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
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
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

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: filtered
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
                            e.name,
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
                                  await repo.changeStatusMasterClass(e.id);
                                  context.showSnackbar("Class status changed.");
                                  break;
                                case 1:
                                  final used = await repo.isClassUsed(e.id);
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
                                    await repo.deleteMasterClass(e.id);
                                    context.showSnackbar(
                                      "Class deleted successfully.",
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
        () => context.showAppBottomSheet(const AddUpdateMasterClass()),
      ),
    );
  }
}
