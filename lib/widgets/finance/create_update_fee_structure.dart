import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/finance_provider.dart';
import '../inputs/checkbox_widget.dart';
import '../inputs/select_acad_year.dart';
import '../inputs/select_fee_type.dart';
import '../inputs/select_year_class.dart';
import '../inputs/text_input_widget.dart';

class CreateUpdateFeeStructure extends HookConsumerWidget {
  const CreateUpdateFeeStructure({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final selectedYearId = useState<int?>(null);
    final selectedClassId = useState<int?>(null);
    final selectedFeeTypeId = useState<int?>(null);
    final amountController = useTextEditingController();
    final isMonthly = useState<bool>(false);
    final monthsController = useTextEditingController(text: "12");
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
                child: SelectAcadYear(
                  value: selectedYearId.value,
                  onChanged: (x) => selectedYearId.value = x,
                ),
              ),
              Expanded(
                child: SelectYearClass(
                  value: selectedClassId.value,
                  onChanged: (x) => selectedClassId.value = x,
                ),
              ),
              Expanded(
                child: SelectFeeType(
                  value: selectedFeeTypeId.value,
                  onChanged: (x) => selectedFeeTypeId.value = x,
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: TextInputWidget(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  labelText: "Amount",
                  hintText: "e.g 2000",
                ),
              ),
              Expanded(
                child: CheckboxWidget(
                  value: isMonthly.value,
                  onChanged: (val) => isMonthly.value = val ?? false,
                ),
              ),
              if (isMonthly.value)
                Expanded(
                  child: TextInputWidget(
                    controller: monthsController,
                    keyboardType: TextInputType.number,
                    labelText: "Month",
                    hintText: "e.g 12",
                  ),
                ),
            ],
          ),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState?.validate() != true) return;

              if (selectedYearId.value == null ||
                  selectedClassId.value == null ||
                  selectedFeeTypeId.value == null) {
                context.showSnackbar(
                  'Please select academic year, year class & fee type!',
                  type: -1,
                );
                return;
              }

              try {
                await ref
                    .read(financeRepositoryProvider)
                    .createFeeStructure(
                      academicYearId: selectedYearId.value!,
                      yearClassId: selectedClassId.value!,
                      feeTypeId: selectedFeeTypeId.value!,
                      amount: double.parse(amountController.text),
                      isMonthly: isMonthly.value,
                      months: isMonthly.value
                          ? int.parse(monthsController.text)
                          : null,
                    );
                context.showSnackbar("fee structure created successfully.");
                context.pop();
              } catch (e) {
                context.showSnackbar(e.toString(), type: -1);
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
