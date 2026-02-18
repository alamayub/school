import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../providers/school_provider.dart';
import '../providers/util_provider.dart';
import '../widgets/inputs/text_input_widget.dart';

class SchoolRegistrationScreen extends HookConsumerWidget {
  const SchoolRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final nameController = useTextEditingController(
      text: 'Nepal Rastriya Bidhyalay',
    );
    final addressCtrl = useTextEditingController(text: 'Birgunj, Parsa, Nepal');
    final phoneCtrl = useTextEditingController(text: '9876543210');
    final schoolLogo = useState<String?>(null);

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400,
          child: Form(
            key: formKey,
            child: Column(
              spacing: 12,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    "School Registration",
                    style: context.text.titleSmall,
                  ),
                ),
                TextInputWidget(
                  controller: nameController,
                  labelText: 'School Name',
                ),
                TextInputWidget(
                  controller: addressCtrl,
                  labelText: 'School Address',
                ),
                TextInputWidget(
                  controller: phoneCtrl,
                  labelText: 'School Phone',
                ),
                GestureDetector(
                  onTap: () async {
                    try {
                      final notifier = ref.read(utilRepositoryProvider);
                      final imageFile = await notifier.pickImage();
                      if (imageFile != null) {
                        final savedImage = await notifier.saveLogoLocally(
                          imageFile,
                          fileName: 'schoolLogo',
                        );
                        schoolLogo.value = savedImage;
                      }
                    } catch (e) {
                      context.showSnackbar(e.toString(), type: -1);
                    }
                  },
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: context.containerBg,
                      border: Border.all(color: context.borderColor),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      schoolLogo.value != null
                          ? 'Logo Selected'
                          : 'Select Logo',
                      style: context.text.labelMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  child: const Text("Create"),
                  onPressed: () async {
                    try {
                      if (formKey.currentState?.validate() != true) {
                        return;
                      }
                      final repo = ref.read(schoolRepositoryProvider);
                      await repo.createSchoolWithDefaults(
                        schoolName: nameController.text.trim(),
                        address: addressCtrl.text.trim(),
                        phone: phoneCtrl.text.trim(),
                        logoPath: schoolLogo.value,
                      );
                      context.showSnackbar("School created successfully.");

                      ref.invalidate(schoolProvider);
                    } catch (e) {
                      context.showSnackbar(e.toString(), type: -1);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
