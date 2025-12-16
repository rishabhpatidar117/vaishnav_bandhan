import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class Loader extends StatelessWidget {
  final bool loading;
  const Loader(this.loading, {super.key});
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: loading,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white.withOpacity(0.3),
        child: Center(
          child: LoadingAnimationWidget.fourRotatingDots(
              color: Colors.red, size: 80),
        ),
      ),
    );
  }
}

class RefreshLoader extends StatelessWidget {
  final bool loading;
  final VoidCallback? onTap;
  const RefreshLoader({super.key, this.loading = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: onTap,
        icon: loading
            ? LoadingAnimationWidget.threeRotatingDots(
                color: Colors.blueAccent, size: 35)
            : const Icon(Icons.refresh));
  }
}
