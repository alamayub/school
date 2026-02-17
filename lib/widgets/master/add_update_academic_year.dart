import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/academic_year_provider.dart';
import '../inputs/date_input.dart';
import '../inputs/text_input_widget.dart';

class AddUpdateAcademicYear extends HookConsumerWidget {
  const AddUpdateAcademicYear({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final nameController = useTextEditingController();
    final startDate = useState<DateTime?>(null);
    final endDate = useState<DateTime?>(null);
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextInputWidget(
            required: true,
            controller: nameController,
            labelText: "Academic Year Name",
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: DateInput(
                  label: 'Start Date',
                  onChanged: (date) {
                    startDate.value = date;
                  },
                ),
              ),
              Expanded(
                child: DateInput(
                  label: 'End Date',
                  onChanged: (date) {
                    endDate.value = date;
                  },
                ),
              ),
            ],
          ),

          ElevatedButton(
            child: const Text("Create Year"),
            onPressed: () async {
              if (formKey.currentState?.validate() != true) {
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
                context.pop();
              } catch (e) {
                log(' Error creating academic year: $e');
                context.showSnackbar(e.toString(), type: -1);
              }
            },
          ),
        ],
      ),
    );
  }
}
