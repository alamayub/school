import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/finance_provider.dart';

class CreateUpdateFeeType extends HookConsumerWidget {
  const CreateUpdateFeeType({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final controller = useTextEditingController();
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: "Fee Type Name"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState?.validate() != true) {
                return;
              }

              try {
                if (controller.text.isEmpty) return;

                await ref
                    .read(financeRepositoryProvider)
                    .createFeeType(controller.text);
                context.showSnackbar("fee type created successfully.");
                context.pop();
              } catch (e) {
                context.showSnackbar(e.toString(), type: -1);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
