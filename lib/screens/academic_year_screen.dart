import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../providers/academic_year_provider.dart';

class AcademicYearScreen extends HookConsumerWidget {
  const AcademicYearScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearsAsync = ref.watch(academicYearsProvider);

    final nameController = useTextEditingController();
    final startDate = useState<DateTime?>(null);
    final endDate = useState<DateTime?>(null);

    return Scaffold(
      appBar: AppBar(title: const Text("Academic Years")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Create Form
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Year Name (2025-26)",
              ),
            ),

            const SizedBox(height: 8),

            Row(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                    );
                    startDate.value = picked;
                  },
                  child: Text(
                    startDate.value == null
                        ? "Select Start Date"
                        : startDate.value!.toLocal().toString().split(' ')[0],
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                    );
                    endDate.value = picked;
                  },
                  child: Text(
                    endDate.value == null
                        ? "Select End Date"
                        : endDate.value!.toLocal().toString().split(' ')[0],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isEmpty ||
                    startDate.value == null ||
                    endDate.value == null) {
                  return;
                }

                try {
                  await ref
                      .read(academicYearRepositoryProvider)
                      .createAcademicYear(
                        name: nameController.text.trim(),
                        startDate: startDate.value!,
                        endDate: endDate.value!,
                      );
                  context.showSnackbar("Academic year created successfully.");

                  nameController.clear();
                } catch (e) {
                  context.showSnackbar(e.toString(), type: -1);
                }
              },
              child: const Text("Create Year"),
            ),

            const Divider(),

            /// List Years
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

                      return ListTile(
                        title: Text(year.name),
                        subtitle: Text("${year.startDate} - ${year.endDate}"),
                        trailing: year.isActive
                            ? const Chip(
                                label: Text("Active"),
                                backgroundColor: Colors.green,
                              )
                            : null,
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
      ),
    );
  }
}
