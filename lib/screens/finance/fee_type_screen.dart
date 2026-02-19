import 'package:flutter/material.dart';

import '../../config/extensions.dart';
import '../../providers/finance_provider.dart';
import '../../widgets/finance/create_update_fee_type.dart';
import '../../widgets/inputs/dataview_widget.dart';

class FeeTypeScreen extends StatelessWidget {
  const FeeTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: DataViewWidget(
          provider: feeTypeStreamProvider,
          dataBuilder: (data) => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: data
                .map(
                  (e) => Container(
                    decoration: BoxDecoration(
                      color: context.containerBg,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: context.borderColor),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      e.name,
                      style: context.text.bodySmall?.copyWith(fontSize: 13),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
      floatingActionButton: context.fabTo(
        () => context.showAppBottomSheet(const CreateUpdateFeeType()),
      ),
    );
  }
}
