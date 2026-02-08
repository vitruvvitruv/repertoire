import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

InputDecoration sharedInputDecoration(String label) {
  return InputDecoration(
    labelText: label,
    labelStyle: const TextStyle(
      color: AppColors.metalGold,
      fontWeight: FontWeight.w600,
    ),
    filled: true,
    fillColor: AppColors.lightGoldBackground,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  );
}

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;
  final bool requiredField;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.keyboardType,
    this.requiredField = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        decoration: sharedInputDecoration(label),
        keyboardType: keyboardType,
        validator: requiredField
            ? (v) => v == null || v.trim().isEmpty ? '$label ist Pflicht' : null
            : null,
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }
}
