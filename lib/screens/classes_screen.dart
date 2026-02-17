import 'package:flutter/material.dart';
import 'package:school/config/extensions.dart';

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Classes')),
      floatingActionButton: context.fabTo(() => Text('Add Class')),
    );
  }
}
