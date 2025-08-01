import 'package:flutter/material.dart';

class DefaultTextField extends StatelessWidget {
  String hintText;
  TextEditingController controller;
  int? maxLines;
  String? Function(String?)? validator;
  DefaultTextField({
    required this.hintText,
    required this.controller,
    this.maxLines,
    required this.validator,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      decoration: InputDecoration(hintText: hintText),
      controller: controller,
      minLines: 1,
      maxLines: maxLines,
    );
  }
}
