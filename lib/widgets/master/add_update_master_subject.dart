import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/master_provider.dart';
import '../inputs/text_input_widget.dart';

class AddUpdateMasterSubject extends HookConsumerWidget {
  const AddUpdateMasterSubject({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final nameController = useTextEditingController();
    final codeController = useTextEditingController();

    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: TextInputWidget(
                  controller: codeController,
                  labelText: "Subject Code",
                  hintText: "E.g EN, NP, MTH...",
                ),
              ),
              Expanded(
                child: TextInputWidget(
                  controller: nameController,
                  labelText: "Subject Name",
                  hintText: "English, Nepali, Mathematics...",
                ),
              ),
            ],
          ),

          ElevatedButton(
            child: const Text("Create Subject"),
            onPressed: () async {
              if (formKey.currentState?.validate() != true) {
                return;
              }

              try {
                // TODO: Map<String, String> will be passed here
                await ref
                    .read(masterRepositoryProvider)
                    .createMasterSubject(
                      name: nameController.text.trim(),
                      code: codeController.text.trim(),
                    );
                context.showSnackbar("Subject created successfully.");
                context.pop();
              } catch (e) {
                context.showSnackbar(e.toString(), type: -1);
              }
            },
          ),
        ],
      ),
    );
  }
}
