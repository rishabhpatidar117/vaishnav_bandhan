import 'package:vaishnav_bandhan/features/base/interest/controller/interest_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../common/widgets/gap.dart';

showConfirmation(
  BuildContext context,
  InterestController controller,
  String text,
  VoidCallback onTap, [
  Color color = Colors.green,
]) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded, size: 50),
      title: const Text('Confirmation'),
      content: Text("Do you really want to $text this profile?"),
      actions: [
        SizedBox(
          width: MediaQuery.of(context).size.width / 1,
          height: 40,
          child: Obx(
            () => controller.isLoading.value
                ? LoadingAnimationWidget.threeRotatingDots(
                    color: Colors.green,
                    size: 35,
                  )
                : TextButton(
                    onPressed: onTap,
                    style: TextButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(text, style: const TextStyle(fontSize: 16)),
                  ),
          ),
        ),
        const GapWidget(size: -8),
        SizedBox(
          width: MediaQuery.of(context).size.width / 1,
          height: 40,
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
            child: const Text('No', style: TextStyle(fontSize: 16)),
          ),
        ),
      ],
    ),
  );
}
