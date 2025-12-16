import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KeyValueWidget extends StatelessWidget {
  final String title;
  final String? value;
  final String? initialValue;
  const KeyValueWidget(
      {super.key, required this.title, this.value, this.initialValue});
  @override
  Widget build(BuildContext context) {
    if (value == null || value?.trim() == "" || value!.isEmpty) {
      return const SizedBox();
    }
    if ((initialValue != null) &&
        (initialValue?.trim() == "" || initialValue!.isEmpty)) {
      return const SizedBox();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: (MediaQuery.of(context).size.width / 2) - 50,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ),
          Expanded(
            child: Text(
              '$designed',
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  String? get designed => (value?.length ?? 0) > 0
      ? '${value?.substring(0, 1).capitalize}${value?.substring(1)}'
      : value;
}
