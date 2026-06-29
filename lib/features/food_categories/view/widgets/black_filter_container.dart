import 'package:flutter/material.dart';

class BlackFilterContainer extends StatelessWidget {
  const BlackFilterContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.black.withValues(alpha: 0.7),
      ),
    );
  }
}
