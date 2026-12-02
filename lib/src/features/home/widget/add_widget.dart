import 'package:app/src/core/consts/app_colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AdWidget extends StatefulWidget {
  const AdWidget({super.key});

  @override
  State<AdWidget> createState() => _AdWidgetState();
}

class _AdWidgetState extends State<AdWidget> {
  final CarouselSliderController carouselSliderController =
      CarouselSliderController();

  final List<String> images = [
    'assets/images/reklama1.png',
    'assets/images/reklama2.png',
    'assets/images/reklama3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: MediaQuery.sizeOf(context).width * 0.23,
          width: double.infinity,
          child: CarouselSlider.builder(
            carouselController: carouselSliderController,
            options: CarouselOptions(
              autoPlay: true,
              viewportFraction: 1.0,
            ),
            itemCount: images.length,
            itemBuilder: (context, index, realIndex) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    images[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          top: 0,
          bottom: 0,
          right: 60,
          child: GestureDetector(
            onTap: () {
              carouselSliderController.nextPage();
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.white.withAlpha(50),
              child: Icon(
                CupertinoIcons.chevron_forward,
                color: AppColors.black,
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          bottom: 0,
          left: 60,
          child: GestureDetector(
            onTap: () {
              carouselSliderController.previousPage();
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.white.withAlpha(50),
              child: Icon(
                CupertinoIcons.chevron_back,
                color: AppColors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }
}