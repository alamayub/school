import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/nav_provider.dart';
import '../widgets/root/bottom_appbar_widget.dart';

class RootScreen extends ConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(currentNavIndexProvider);
    final menus = ref.watch(appMenuProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("School Management System")),
      body: Row(
        spacing: 16,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Container(
          //   width: 200,
          //   height: double.infinity,
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withAlpha(0.1.toAlpha),
          //         blurRadius: 4,
          //         offset: const Offset(0, 2),
          //       ),
          //     ],
          //   ),
          //   child: const SidebardWidget(),
          // ),
          Expanded(child: Center(child: menus[index].widget)),
        ],
      ),
      bottomNavigationBar: const BottomAppbarWidget(),
    );
  }
}
