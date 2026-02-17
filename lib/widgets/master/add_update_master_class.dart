import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/master_provider.dart';
import '../inputs/text_input_widget.dart';

class AddUpdateMasterClass extends HookConsumerWidget {
  const AddUpdateMasterClass({super.key});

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
            labelText: "Class Name",
            hintText: "e.g 1, 2, 3, etc.",
          ),

          ElevatedButton(
            child: const Text("Create Class"),
            onPressed: () async {
              if (formKey.currentState?.validate() != true) {
                return;
              }

              try {
                if (nameController.text.isEmpty) return;

                await ref
                    .read(masterRepositoryProvider)
                    .createMasterClass(nameController.text.trim());
                context.showSnackbar("Class created successfully.");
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
