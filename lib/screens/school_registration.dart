import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../providers/school_provider.dart';
import '../widgets/inputs/text_input_widget.dart';

class SchoolRegistrationScreen extends HookConsumerWidget {
  const SchoolRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nameController = useTextEditingController();

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400,
          child: Column(
            spacing: 16,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Register School"),
              TextInputWidget(
                controller: nameController,
                labelText: 'School Name',
              ),
              TextButton(
                child: const Text("Create"),
                onPressed: () async {
                  try {
                    final repo = ref.read(schoolRepositoryProvider);
                    await repo.createSchoolWithDefaults(
                      schoolName: nameController.text,
                    );
                    context.showSnackbar("School created successfully.");

                    ref.invalidate(schoolProvider);
                  } catch (e) {
                    context.showSnackbar(e.toString(), type: -1);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
