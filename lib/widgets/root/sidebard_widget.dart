import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/nav_provider.dart';

class SidebardWidget extends ConsumerWidget {
  const SidebardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menus = ref.watch(appMenuProvider);
    final currentIndex = ref.watch(currentNavIndexProvider);
    return ListView.builder(
      shrinkWrap: true,
      itemCount: menus.length,
      itemBuilder: (context, index) => ListTile(
        dense: true,
        selected: currentIndex == index,
        onTap: () {
          ref.read(currentNavIndexProvider.notifier).state = index;
        },
        title: menus[index].widget,
        minLeadingWidth: 0,
        leading: Icon(menus[index].icon, size: 18),
      ),
    );
  }
}
