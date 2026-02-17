import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/school_provider.dart';
import '../widgets/generic/submit_button.dart';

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
              TextField(controller: nameController),
              SubmitButton(
                title: "Create",
                onPressed: () async {
                  final repo = ref.read(schoolRepositoryProvider);
                  await repo.createSchool(name: nameController.text);
                  ref.invalidate(schoolProvider);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
