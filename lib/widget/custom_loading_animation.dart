import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomLoadingAnimation extends StatelessWidget {
  final Color color;
  final double size;
  const CustomLoadingAnimation(
      {super.key, this.size = 100, this.color = const Color(0xff114BB7)});

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.staggeredDotsWave(
      color: color,
      size: size,
    );
  }
}
