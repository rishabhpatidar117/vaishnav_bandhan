// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class YImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  const YImage({
    super.key,
    required this.url,
    this.width,
    this.height = 310,
  });
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      height: height,
      width: width,
      fit: BoxFit.cover,
      errorWidget: (context, url, error) {
        return Image.asset(
          "assets/images/Capture.PNG",
          fit: BoxFit.cover,
          height: height,
          width: width,
        );
      },
    );
  }
}
