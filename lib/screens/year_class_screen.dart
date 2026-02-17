import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../widgets/master/add_update_year_class.dart';
import '../widgets/master/year_class_widget.dart';

class YearClassScreen extends HookConsumerWidget {
  const YearClassScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: const YearClassWidget(),
      floatingActionButton: context.fabTo(
        () => context.showAppBottomSheet(const AddUpdateYearClass()),
      ),
    );
  }
}
