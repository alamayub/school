import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../database/app_database.dart';
import '../../providers/staffs_provider.dart';
import '../inputs/select_role.dart';
import '../inputs/text_input_widget.dart';

class AddUpdateStaff extends HookConsumerWidget {
  final StaffsData? staff;
  const AddUpdateStaff({super.key, this.staff});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final name = useTextEditingController(text: staff?.name ?? '');
    final role = useState<int?>(staff?.roleId);
    final salary = useTextEditingController(
      text: staff?.salary.toString() ?? '',
    );
    final phone = useTextEditingController(text: staff?.phone ?? '');
    final address = useTextEditingController(text: staff?.address ?? '');
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextInputWidget(
            required: true,
            controller: name,
            labelText: "Staff Name",
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: SelectRole(
                  value: role.value,
                  onChanged: (val) => role.value = val,
                ),
              ),
              Expanded(
                child: TextInputWidget(
                  controller: salary,
                  keyboardType: TextInputType.number,
                  labelText: "Salary",
                ),
              ),
            ],
          ),
          TextInputWidget(
            required: true,
            controller: phone,
            keyboardType: TextInputType.number,
            labelText: "Phone",
          ),
          TextInputWidget(
            required: true,
            controller: address,
            labelText: "Address",
          ),

          ElevatedButton(
            child: const Text("Create Staff"),
            onPressed: () async {
              if (formKey.currentState?.validate() != true) {
                return;
              }

              if (role.value == null) {
                context.showSnackbar("Please select a role.", type: -1);
                return;
              }

              try {
                if (staff == null) {
                  await ref
                      .read(staffsRepositoryProvider)
                      .createStaff(
                        name: name.text.trim(),
                        roleId: role.value!,
                        salary: double.tryParse(salary.text.trim()) ?? 0.0,
                        phone: phone.text.trim(),
                        address: address.text.trim(),
                      );
                } else {
                  await ref
                      .read(staffsRepositoryProvider)
                      .updateStaff(
                        id: staff!.id,
                        name: name.text.trim(),
                        roleId: role.value!,
                        salary: double.tryParse(salary.text.trim()) ?? 0.0,
                        phone: phone.text.trim(),
                        address: address.text.trim(),
                      );
                }

                context.showSnackbar(
                  "Staff ${staff == null ? "created" : "updated"} successfully.",
                );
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
