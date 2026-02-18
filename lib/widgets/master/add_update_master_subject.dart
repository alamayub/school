import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../inputs/text_input_widget.dart';

class AddUpdateMasterSubject extends HookConsumerWidget {
  const AddUpdateMasterSubject({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final nameController = useTextEditingController();

    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextInputWidget(
            required: true,
            controller: nameController,
            labelText: "Subject Name",
          ),

          ElevatedButton(
            child: const Text("Create Subject"),
            onPressed: () async {
              if (formKey.currentState?.validate() != true) {
                return;
              }

              try {
                if (nameController.text.isEmpty) return;
                // TODO: Map<String, String> will be passed here
                // await ref
                //     .read(masterRepositoryProvider)
                //     .createMasterSubject(nameController.text.trim());
                // context.showSnackbar("Subject created successfully.");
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
