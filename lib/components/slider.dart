import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/cache_images.dart';
import 'package:zomocook_user/utils/dimension.dart';

class CarouselSliderWidget extends StatefulWidget {
  final List<dynamic>? list;
  final double? height;
  final Function(String, String)? onItemClick;
  final double? radius;
  final BoxFit? boxFit;
  const CarouselSliderWidget({
    super.key,
    this.list,
    this.height,
    this.onItemClick,
    this.radius,
    this.boxFit,
  });

  @override
  State createState() => _CarouselSliderWidgetState();
}

class _CarouselSliderWidgetState extends State<CarouselSliderWidget> {
  final PageController _controller = PageController();
  // final getImage = Get.find<ProductDetailController>().orderRes.value.response;
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _currentIndex = _controller.page!.round();
      });
    });
    _startAutoSlider();
    // Get.find <OrderDetailController>().fetchOrderDetail("99");
  }

  void _startAutoSlider() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentIndex < widget.list!.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0; // Loop back to the first image
      }
      _controller.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    _controller.dispose(); // Dispose of the PageController
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        SizedBox(
          height: widget.height ?? height * 0.25,
          child: Center(
            child: PageView.builder(
              controller: _controller,
              itemCount: widget.list!.length,
              itemBuilder: (context, index) {
                final image = widget.list![index].image;
                return GestureDetector(
                  onTap: () {
                    if (widget.onItemClick != null) {
                      widget.onItemClick!(
                        widget.list![index].id,
                        widget.list![index].vendorId,
                      );
                    }
                  },
                  child: CacheImages(
                    img: image,
                    height: height * 0.25,
                    width: width,
                    boxFit: widget.boxFit ?? BoxFit.fill,
                    borderRadius: BorderRadius.circular(
                      getResponsiveFontSize(context, widget.radius ?? 0.01),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: height * 0.01),
        _buildIndicators(),
      ],
    );
  }

  Widget _buildIndicators() {
    if (widget.list!.isEmpty) {
      return const SizedBox();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.list!.length, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          height: 10,
          width: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentIndex == index
                ? AppColor.appBlueClr
                : Colors.grey.withValues(alpha: 0.3),
          ),
        );
      }),
    );
  }
}
