import 'package:dio/dio.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/common/models/image_slider/image_slider_model.dart';
import 'package:flutter/material.dart';

import 'package:vaishnav_bandhan/features/base/home/home_slider/dot_slider.dart';

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key});

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: apicall(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            height: 270,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Text('${snapshot.error}');
        } else {
          return DotSlider(items: snapshot.data);
        }
      },
    );
  }

  Future<List<ImageSliderModel>> apicall() async {
    Dio dio = Dio();
    final response = await dio.post(Urls.sliderUrl);
    if (response.statusCode == 200) {
      final data = response.data;

      return (data['data'] as List<dynamic>)
          .map((e) => ImageSliderModel.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to load images');
    }
  }
}
