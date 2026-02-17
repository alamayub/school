import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/academic_year_provider.dart';
import '../providers/master_provider.dart';
import '../providers/year_class_provider.dart';

class YearClassScreen extends HookConsumerWidget {
  const YearClassScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final academicYearsAsync = ref.watch(academicYearsProvider);
    final classesAsync = ref.watch(masterClassesProvider);
    final subjectsAsync = ref.watch(masterSubjectsProvider);

    final selectedYear = useState<int?>(null);
    final selectedClass = useState<int?>(null);

    final sections = useState<List<String>>([]);
    final subjectSelection = useState<Set<int>>({});

    final sectionController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Create Year Class")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: academicYearsAsync.when(
          data: (years) {
            if (years.isEmpty) {
              return const Center(child: Text("No academic years found"));
            }
            return classesAsync.when(
              data: (classes) {
                if (classes.isEmpty) {
                  return const Center(child: Text("No classes found"));
                }
                return subjectsAsync.when(
                  data: (subjects) {
                    if (subjects.isEmpty) {
                      return const Center(child: Text("No subjects found"));
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Academic Year Dropdown
                        DropdownButton<int>(
                          value: selectedYear.value,
                          hint: const Text("Select Academic Year"),
                          items: years
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.id,
                                  child: Text(e.name),
                                ),
                              )
                              .toList(),
                          onChanged: (val) => selectedYear.value = val,
                        ),

                        const SizedBox(height: 16),

                        /// Class Dropdown
                        DropdownButton<int>(
                          value: selectedClass.value,
                          hint: const Text("Select Class"),
                          items: classes
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.id,
                                  child: Text(e.name),
                                ),
                              )
                              .toList(),
                          onChanged: (val) => selectedClass.value = val,
                        ),

                        const SizedBox(height: 20),

                        /// Add Section
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: sectionController,
                                decoration: const InputDecoration(
                                  labelText: "Add Section (A, B, C...)",
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                final value = sectionController.text.trim();

                                if (value.isEmpty) return;

                                sections.value = [...sections.value, value];

                                sectionController.clear();
                              },
                            ),
                          ],
                        ),

                        Wrap(
                          children: sections.value
                              .map(
                                (e) => Chip(
                                  label: Text(e),
                                  onDeleted: () {
                                    sections.value = sections.value
                                        .where((s) => s != e)
                                        .toList();
                                  },
                                ),
                              )
                              .toList(),
                        ),

                        const SizedBox(height: 20),

                        /// Subjects Multi Select
                        const Text("Select Subjects"),

                        Expanded(
                          child: ListView(
                            children: subjects.map((subject) {
                              final selected = subjectSelection.value.contains(
                                subject.id,
                              );

                              return CheckboxListTile(
                                value: selected,
                                title: Text(subject.name),
                                onChanged: (_) {
                                  final updated = Set<int>.from(
                                    subjectSelection.value,
                                  );

                                  if (selected) {
                                    updated.remove(subject.id);
                                  } else {
                                    updated.add(subject.id);
                                  }

                                  subjectSelection.value = updated;
                                },
                              );
                            }).toList(),
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () async {
                            if (selectedYear.value == null ||
                                selectedClass.value == null ||
                                sections.value.isEmpty ||
                                subjectSelection.value.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Fill all fields"),
                                ),
                              );
                              return;
                            }

                            await ref
                                .read(yearClassRepositoryProvider)
                                .createYearClass(
                                  academicYearId: selectedYear.value!,
                                  masterClassId: selectedClass.value!,
                                  sections: sections.value,
                                  subjectIds: subjectSelection.value.toList(),
                                );

                            Navigator.pop(context);
                          },
                          child: const Text("Save"),
                        ),
                      ],
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (e, _) => Text(e.toString()),
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text(e.toString()),
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text(e.toString()),
        ),
      ),
    );
  }
}
