import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hinttext;
  final String? leading;
  final String? prefixText;
  final bool obsecuretext;
  final Widget? trailing;
  final TextInputType? keyboardType;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final Function(String)? onChange;

  const MyTextfield({
    super.key,
    this.onTap,
    this.keyboardType,
    this.prefixText,
    this.trailing,
    required this.controller,
    required this.hinttext,
    this.leading,
    required this.obsecuretext,
    this.validator,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      validator: validator,
      // onTap: onpressed,
      onChanged: onChange,
      controller: controller,
      obscureText: obsecuretext,
      decoration: InputDecoration(
        suffixIcon: trailing,
        prefixText: prefixText,
        errorStyle: TextStyle(color: AppColors.black, fontSize: 14),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        fillColor: Colors.grey.shade200,
        filled: true,
        hintText: hinttext,
        hintStyle: TextStyle(color: Colors.grey.shade500),
      ),
    );
  }

  // onpressed() {}
}
