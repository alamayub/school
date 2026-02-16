import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/school_provider.dart';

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
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Register School"),
              const SizedBox(height: 16),
              TextField(controller: nameController),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  final repo = ref.read(schoolRepositoryProvider);
                  await repo.createSchool(name: nameController.text);
                  ref.invalidate(schoolProvider);
                },
                child: const Text("Create"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
