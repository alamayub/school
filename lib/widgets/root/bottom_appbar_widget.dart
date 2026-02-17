import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:school/providers/nav_provider.dart';

class BottomAppbarWidget extends ConsumerWidget {
  const BottomAppbarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentNavIndexProvider);
    final items = ref
        .watch(appMenuProvider)
        .map((e) => BottomNavigationBarItem(icon: Icon(e.icon), label: e.title))
        .toList();
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: (x) => ref.read(currentNavIndexProvider.notifier).state = x,
      items: items,
    );
  }
}
