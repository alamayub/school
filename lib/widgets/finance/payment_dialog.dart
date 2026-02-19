import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PaymentDialog extends HookConsumerWidget {
  final int studentFeeId;

  const PaymentDialog({required this.studentFeeId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController();

    return AlertDialog(
      title: const Text("Pay Fee"),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(labelText: "Amount"),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            // await ref
            //     .read(financeRepoProvider)
            //     .payFee(
            //       studentFeeId: studentFeeId,
            //       amount: double.parse(controller.text),
            //       paymentMode: "Cash",
            //     );
            // Navigator.pop(context);
          },
          child: const Text("Pay"),
        ),
      ],
    );
  }
}
