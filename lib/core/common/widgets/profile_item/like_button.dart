import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class YLikeButton extends StatelessWidget {
  final int profileId;
  final bool loading;
  final bool isLiked;
  final Color? color;
  final VoidCallback onTap;
  const YLikeButton(
      {super.key,
      required this.profileId,
      this.color,
      this.loading = false,
      required this.onTap,
      required this.isLiked});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: 50,
      child: (loading)
          ? Center(
              child: LoadingAnimationWidget.threeRotatingDots(
                color: Colors.red,
                size: 30,
              ),
            )
          : Center(
              child: IconButton(
                onPressed: onTap,
                icon: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : color ?? Colors.red,
                  size: 30,
                ),
                highlightColor: Colors.transparent,
              ),
            ),
    );
  }
}
