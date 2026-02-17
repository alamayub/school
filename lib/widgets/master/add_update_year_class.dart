import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../database/app_database.dart';
import '../../providers/academic_year_provider.dart';
import '../../providers/master_provider.dart';
import '../../providers/year_class_provider.dart';
import '../inputs/dataview_widget.dart';
import '../inputs/select_widget.dart';
import '../inputs/text_input_widget.dart';

class AddUpdateYearClass extends HookConsumerWidget {
  const AddUpdateYearClass({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final selectedYear = useState<int?>(null);
    final selectedClass = useState<int?>(null);

    final subjectSelection = useState<Set<int>>({});

    final sectionController = useTextEditingController();

    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Assign Subjects to Class', style: context.text.titleMedium),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: SelectWidget<AcademicYearData>(
                  value: selectedYear.value,
                  provider: academicYearsProvider,
                  hint: "Select Academic Year",
                  onChanged: (val) => selectedYear.value = val,
                  getId: (year) => year.id,
                  getName: (year) => year.name,
                ),
              ),

              Expanded(
                child: SelectWidget<MasterClassData>(
                  value: selectedClass.value,
                  provider: masterClassesProvider,
                  hint: "Select Class",
                  onChanged: (val) => selectedClass.value = val,
                  getId: (classData) => classData.id,
                  getName: (classData) => classData.name,
                ),
              ),
            ],
          ),

          /// Add Section
          TextInputWidget(
            controller: sectionController,
            labelText: "Add Section (A, B, C...)",
          ),

          /// Subjects Multi Select
          const Text("Select Subjects"),

          DataViewWidget(
            provider: masterSubjectsProvider,
            dataBuilder: (subjects) {
              if (subjects.isEmpty) {
                return const Text("No subjects found");
              }
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: subjects.map((subject) {
                  return FilterChip(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    label: Text(subject.name),
                    labelStyle: context.text.labelMedium?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      color: subjectSelection.value.contains(subject.id)
                          ? Colors.white
                          : context.color.onSurface,
                    ),
                    selected: subjectSelection.value.contains(subject.id),

                    selectedColor: context.color.primary,
                    onSelected: (_) {
                      final updated = Set<int>.from(subjectSelection.value);

                      if (updated.contains(subject.id)) {
                        updated.remove(subject.id);
                      } else {
                        updated.add(subject.id);
                      }

                      subjectSelection.value = updated;
                    },
                  );
                }).toList(),
              );
            },
          ),

          ElevatedButton(
            onPressed: () async {
              if (selectedYear.value == null ||
                  selectedClass.value == null ||
                  subjectSelection.value.isEmpty) {
                context.showSnackbar("Fill all fields", type: 0);
                return;
              }

              try {
                final selectedSections = sectionController.text
                    .split(",")
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList();

                await ref
                    .read(yearClassRepositoryProvider)
                    .createYearClass(
                      academicYearId: selectedYear.value!,
                      masterClassId: selectedClass.value!,
                      sections: selectedSections,
                      subjectIds: subjectSelection.value.toList(),
                    );
                context.showSnackbar("Year Class created successfully");
                context.pop();
              } catch (e) {
                context.showSnackbar("Failed to create Year Class", type: -1);
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
