import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class CusttomElevatedButtton extends StatelessWidget {
  String label;
  void Function()? onPressed;
  CusttomElevatedButtton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(double.maxFinite, 52),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(color: AppTheme.white),
      ),
    );
  }
}
