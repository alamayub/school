import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/master_provider.dart';

class MasterClassesWidget extends HookConsumerWidget {
  const MasterClassesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchClass = useState("");
    final classController = useTextEditingController();
    final classesAsync = ref.watch(masterClassesProvider);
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
                child: TextField(
                  controller: classController,
                  decoration: const InputDecoration(labelText: "Class Name"),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (classController.text.isEmpty) return;

                  await repo.createMasterClass(classController.text.trim());
                  context.showSnackbar("Class created successfully.");
                  classController.clear();
                },
                child: const Text("Add"),
              ),
            ],
          ),
        ),

        Expanded(
          child: classesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text(e.toString())),
            data: (classes) {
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
                    title: Text(c.name),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        final used = await repo.isClassUsed(c.id);

                        if (used) {
                          context.showSnackbar(
                            "Cannot delete. Class already used.",
                            type: -1,
                          );
                          return;
                        }

                        await repo.deactivateMasterClass(c.id);
                        context.showSnackbar("Class deleted successfully.");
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
