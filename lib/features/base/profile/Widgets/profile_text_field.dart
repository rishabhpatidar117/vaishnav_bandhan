import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class ProfileTextField extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool isDisabled;
  final TextEditingController controller;
  final TextInputType type;
  final bool validate;

  final Icon? prefixIcon;
  const ProfileTextField({
    super.key,
    required this.title,
    required this.controller,
    this.onTap,
    this.isDisabled = false,
    this.prefixIcon,
    this.type = TextInputType.text,
    this.validate = true,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        maxLines: null,
        readOnly: isDisabled,
        onTap: onTap,
        validator: validate
            ? (value) {
                if (value!.isEmpty) {
                  return "$title is Missing!";
                } else {
                  return null;
                }
              }
            : null,
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.white,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          prefixIcon: prefixIcon,
          labelText: title,
        ));
  }
}
