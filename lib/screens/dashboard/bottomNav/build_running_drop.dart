import 'package:flutter/material.dart';

class BuildRunningDrop extends StatelessWidget {
  final AnimationController controller;
  final int selectedIndex;
  final int previousIndex;
  final Color color;
  final int itemCount;

  const BuildRunningDrop({
    super.key,
    required this.controller,
    required this.selectedIndex,
    required this.previousIndex,
    required this.color,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    final double deviceWidth = MediaQuery.of(context).size.width;
    final double maxElementWidth = deviceWidth / itemCount;

    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        // Calculate position based on animation
        final position = Tween<double>(
          begin: previousIndex * maxElementWidth,
          end: selectedIndex * maxElementWidth,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: Curves.easeInOut,
          ),
        ).value;

        return Transform.translate(
          offset: Offset(position, 0),
          child: Container(
            width: maxElementWidth,
            alignment: Alignment.center,
            child: Container(
              width: 40, // Line width
              height: 3, // Line thickness
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        );
      },
    );
  }
}