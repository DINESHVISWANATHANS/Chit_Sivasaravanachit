import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:sivasaravanachit/utils/constants.dart';

class AdvertisementPart extends StatefulWidget {
  final Size size;
  final List<String> urlImage;  // Make sure it's not null and properly passed
  const AdvertisementPart({
    Key? key,
    required this.size,
    required this.urlImage,  // Ensure this is a non-null list
  }) : super(key: key);

  @override
  State<AdvertisementPart> createState() => _AdvertisementPartState();
}

class _AdvertisementPartState extends State<AdvertisementPart> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return widget.urlImage.isEmpty
        ? Center(child: Text('No images available'))  // Handling empty list scenario
        : Column(
            children: [
              CarouselSlider.builder(
                itemCount: widget.urlImage.length,
                itemBuilder: (context, index, realIndex) {
                  final urlimage = widget.urlImage[index];
                  return buildImage(urlimage, index);
                },
                options: CarouselOptions(
                  animateToClosest: true,
                  enlargeCenterPage: true,
                  height: widget.size.height * 0.25,
                  autoPlay: true,
                  enableInfiniteScroll: true,
                  autoPlayAnimationDuration: const Duration(milliseconds: 3000),
                  onPageChanged: (index, reason) => setState(() {
                    activeIndex = index;
                  }),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              buildIndicator(),
              const SizedBox(height: 10),
            ],
          );
  }

  Widget buildImage(String urlImage, int index) {
    return Container(
      height: widget.size.height * 0.25,
      width: widget.size.width,
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Image.network(
          urlImage,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Center(child: Icon(Icons.error, color: Colors.red));
          },
        ),
      ),
    );
  }

  Widget buildIndicator() => AnimatedSmoothIndicator(
        activeIndex: activeIndex,
        count: widget.urlImage.length,
        effect: const WormEffect(
          spacing: 2,
          strokeWidth: 18,
          dotHeight: 5,
          dotWidth: 15,
          activeDotColor: maincolor,
        ),
      );
}
