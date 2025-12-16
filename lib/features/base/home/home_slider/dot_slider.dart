//=============================New image dot slider =============================================

import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'package:vaishnav_bandhan/core/common/models/image_slider/image_slider_model.dart';
import 'package:flutter/material.dart'
    hide CarouselController, CarouselView, CarouselScrollPhysics;
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class DotSlider extends StatefulWidget {
  final List<ImageSliderModel>? items;
  const DotSlider({super.key, required this.items});

  @override
  State<DotSlider> createState() => _DotSliderState();
}

class _DotSliderState extends State<DotSlider> {
  int current = 0;
  @override
  Widget build(BuildContext context) {
    if (widget.items == null) {
      return Container();
    }

    return Column(
      children: [
        cs.CarouselSlider.builder(
          itemCount: widget.items?.length,
          itemBuilder: (context, index, realIndex) {
            return GestureDetector(
              onTap: () {
                openImageGallery(widget.items, index);
              },
              child: buildImage('${widget.items?[index].imagePath}', index),
            );
          },
          options: cs.CarouselOptions(
            initialPage: Random().nextInt(widget.items!.length),
            autoPlay: true,
            enlargeCenterPage: true,
            autoPlayCurve: Curves.fastOutSlowIn,
            viewportFraction: 1.0,
            onPageChanged: (index, reason) {
              setState(() {
                current = index;
              });
            },
            aspectRatio: 1.5,
          ),
        ),

        // Car
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.items?.length ?? 0, (index) {
            return Container(
              width: 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(
                vertical: 10.0,
                horizontal: 2.0,
              ),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: current == index ? Colors.blueAccent : Colors.grey,
              ),
            );
          }),
        ),
      ],
    );
  }

  void openImageGallery(List<ImageSliderModel>? items, int initialIndex) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return PhotoViewGallery.builder(
            itemCount: items?.length,
            builder: (context, index) {
              return PhotoViewGalleryPageOptions(
                imageProvider: CachedNetworkImageProvider(
                  items?[index].imagePath ?? '',
                ),
                minScale: PhotoViewComputedScale.contained * 0.8,
                maxScale: PhotoViewComputedScale.covered * 2,
              );
            },
            scrollPhysics: const BouncingScrollPhysics(),
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            pageController: PageController(initialPage: initialIndex),
          );
        },
      ),
    );
  }

  Widget buildImage(String urlImage, int index) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 10),

    //width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.grey,
      borderRadius: BorderRadius.circular(10),
      image: DecorationImage(
        image: CachedNetworkImageProvider(urlImage),
        fit: BoxFit.fill,
      ),
    ),
  );
}
