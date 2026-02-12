import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../components/notification_container.dart';
import '../../utils/space.dart';

class JobCardShimmer extends StatelessWidget {
  const JobCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return NotificationContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Job Title
          shimmerBox(height: 16, width: width * 0.6),
          GapV(0.008),

          /// Company
          shimmerBox(height: 14, width: width * 0.4),
          GapV(0.01),

          /// Location row
          Row(
            children: [
              shimmerBox(
                height: 14,
                width: 14,
                radius: BorderRadius.circular(2),
              ),
              GapH(0.01),
              Expanded(
                child: shimmerBox(height: 14),
              ),
            ],
          ),

          GapV(0.015),

          /// Job type + experience
          Row(
            children: [
              shimmerBox(
                height: 22,
                width: width * 0.25,
                radius: BorderRadius.circular(5),
              ),
              GapH(0.03),
              shimmerBox(
                height: 22,
                width: width * 0.25,
                radius: BorderRadius.circular(5),
              ),
            ],
          ),

          GapV(0.015),

          Divider(
            thickness: 1,
            color: Colors.grey.withOpacity(0.2),
          ),

          GapV(0.01),

          /// Salary + posted
          Row(
            children: [
              Expanded(
                child: shimmerBox(height: 14, width: width * 0.4),
              ),
              shimmerBox(height: 12, width: width * 0.25),
            ],
          ),
        ],
      ),
    );
  }
}
Widget shimmerBox({
  double height = 14,
  double width = double.infinity,
  BorderRadius? radius,
}) {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: radius ?? BorderRadius.circular(4),
      ),
    ),
  );
}
