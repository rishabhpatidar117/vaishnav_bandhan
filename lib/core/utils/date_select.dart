import 'package:flutter/material.dart';

Future<String?> yselectDate(BuildContext context) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(1900),
    lastDate: DateTime.now(),
  );
  if (pickedDate != null) {
    return pickedDate.toString().split(" ")[0];
  }
  return null;
}
