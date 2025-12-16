import 'package:flutter/material.dart';

import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';

class AboutYourselfWidget extends StatelessWidget {
  final String? text;
  const AboutYourselfWidget({super.key, required this.text});
  @override
  Widget build(BuildContext context) {
    if (text != '') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About :',
            style: TextStyle(
              fontSize: 20,
              color: AppColors.bgColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const GapWidget(size: -10),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("$text", style: const TextStyle(fontSize: 16)),
            ),
          ),
        ],
      );
    } else {
      return const SizedBox();
    }
  }
}
