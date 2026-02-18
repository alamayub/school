import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../providers/school_provider.dart';
import '../widgets/generic/loader.dart';
import '../widgets/inputs/text_input_widget.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncData = ref.watch(schoolProvider);
    return asyncData.when(
      data: (data) {
        if (data == null) {
          return Center(child: Text('No school found!'));
        }
        return Center(
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 12,
              children: [
                TextInputWidget(initialValue: data.name),
                TextInputWidget(initialValue: data.address),
                TextInputWidget(initialValue: data.phone),
                Container(
                  height: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: context.containerBg,
                    border: Border.all(color: context.borderColor),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: data.logoPath != null
                      ? Image.file(File(data.logoPath!))
                      : Center(child: Icon(Icons.image, size: 50)),
                ),
              ],
            ),
          ),
        );
      },
      error: (error, stackTrace) =>
          Center(child: Text('ERROR: ${error.toString()}')),
      loading: () => const Center(child: Loader()),
    );
  }
}
