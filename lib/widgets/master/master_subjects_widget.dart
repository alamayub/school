import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/master_provider.dart';

class MasterSubjectsWidget extends HookConsumerWidget {
  const MasterSubjectsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(masterRepositoryProvider);
    final subjectController = useTextEditingController();
    final subjectsAsync = ref.watch(masterSubjectsProvider);
    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: TextField(
                controller: subjectController,
                decoration: const InputDecoration(labelText: "Subject Name"),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (subjectController.text.isEmpty) return;
                await repo.createMasterSubject(subjectController.text.trim());
                context.showSnackbar("Subject created successfully.");
                subjectController.clear();
              },
              child: const Text("Add"),
            ),
          ],
        ),

        Expanded(
          child: subjectsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text(e.toString())),
            data: (subjects) {
              if (subjects.isEmpty) {
                return const Center(child: Text("No subjects found"));
              }
              return ListView.builder(
                itemCount: subjects.length,
                itemBuilder: (_, index) {
                  final s = subjects[index];
                  return ListTile(
                    title: Text(s.name),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        final used = await repo.isSubjectUsed(s.id);

                        if (used) {
                          context.showSnackbar(
                            "Cannot delete. Subject already used.",
                            type: -1,
                          );
                          return;
                        }
                        await repo.deleteMasterSubject(s.id);
                        context.showSnackbar("Subject deleted successfully.");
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
