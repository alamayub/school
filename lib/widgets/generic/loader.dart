import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  final Color? color;
  final double? progress;
  const Loader({
    super.key,
    this.color,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Transform.scale(
        scale: .6,
        child: CircularProgressIndicator(
          color: color,
          value: progress != null ? progress! / 100 : null,
        ),
      ),
    );
  }
}