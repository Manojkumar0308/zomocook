import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CacheImages extends StatelessWidget {
  final String img;
  final BoxShape? boxShape;
  final double height, width;
  final BorderRadius? borderRadius;
  final BoxFit? boxFit;
  final Widget Function(BuildContext, String, Object)? errorWidget;
  const CacheImages({
    super.key,
    required this.img,
    this.boxShape,
    required this.height,
    required this.width,
    this.borderRadius,
    this.boxFit,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: height,
      width: width,
      imageUrl: img,
      imageBuilder: (context, imageProvider) {
        return Container(
          decoration: BoxDecoration(
            // color: Colors.grey,
            borderRadius: borderRadius,
            shape: boxShape ?? BoxShape.rectangle,
            image: DecorationImage(
              fit: boxFit ?? BoxFit.cover,
              image: imageProvider,
            ),
          ),
        );
      },
      placeholder: (context, url) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: borderRadius,
              shape: boxShape ?? BoxShape.rectangle,
            ),
          ),
        );
      },
      errorWidget:
          errorWidget ??
          (context, url, error) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                shape: boxShape ?? BoxShape.rectangle,
                color: Colors.grey.withValues(alpha: 0.5),
              ),
            );
          },
    );
  }
}
