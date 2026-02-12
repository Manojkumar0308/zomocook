import 'package:flutter/material.dart';

import 'bar_item.dart';
import 'build_icon_button.dart';
import 'build_running_drop.dart';

typedef OnButtonPressCallback = void Function(int index);

class WaterDropNavBar extends StatefulWidget {
  /// Background Color of the bar.
  final Color backgroundColor;

  /// Callback When individual barItem is pressed.
  final OnButtonPressCallback onItemSelected;

  /// Current selected index of the bar item.
  final int selectedIndex;

  /// List of bar items that shows horizontally, Minimum 2 and maximum 4 items.
  final List<BarItem> barItems;

  /// Color of water drop which is also the active icon color.
  final Color waterDropColor;

  /// Inactive icon color by default it will use water drop color.
  final Color inactiveIconColor;

  /// Each active & inactive icon size, default value is 30 don't make it too big or small.
  final double height;
  final double width;

  /// Bottom padding of the bar. If nothing is provided the it will use
  /// [MediaQuery.of(context).padding.bottom] value.
  final double? bottomPadding;

  const WaterDropNavBar({
    required this.barItems,
    required this.selectedIndex,
    required this.onItemSelected,
    this.bottomPadding,
    this.backgroundColor = Colors.white,
    this.waterDropColor = const Color(0XFF004AAD),
    this.height = 28,
    this.width = 28,
    Color? inactiveIconColor,
    super.key,
  }) : inactiveIconColor = inactiveIconColor ?? waterDropColor,
       assert(barItems.length > 1, 'You must provide minimum 2 bar items'),
       assert(barItems.length < 5, 'Maximum bar items count is 4');

  @override
  State<WaterDropNavBar> createState() => _WaterDropNavBarState();
}

class _WaterDropNavBarState extends State<WaterDropNavBar>
    with TickerProviderStateMixin {
  int _previousIndex = 0;

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward(from: 0.0);
  }

  void _onTap(int index) {
    final int selectedIndex = widget.selectedIndex;

    if (_controller.isAnimating) {
      return;
    } else if (selectedIndex == index) {
      widget.onItemSelected(index);
    } else {
      _previousIndex = selectedIndex;
      widget.onItemSelected(index);

      _controller.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final int selectedIndex = widget.selectedIndex;
    final Color backgroundColor = widget.backgroundColor;
    final Color dropColor = widget.waterDropColor;
    final List<BarItem> items = widget.barItems;
    final double height = widget.height;
    final double width = widget.width;
    final Color inactiveIconColor = widget.inactiveIconColor;
    final double bottomPadding =
        widget.bottomPadding ?? MediaQuery.of(context).padding.bottom;
    // final double barHeight = 60 + bottomPadding;
    final double navWidth = MediaQuery.of(context).size.width;
    return Container(
      height: size.height*0.08,
      color: backgroundColor,
      child: Center(
        child: SizedBox(
          width: navWidth,
          child: Stack(

            children: <Widget>[
              AnimatedBuilder(
                animation: _controller,
                builder: (_, _) => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // crossAxisAlignment: CrossAxisAlignment.end,
                  children: items.map((BarItem item) {
                    final int index = items.indexOf(item);
                    return Expanded(
                      child: BuildIconButton(
                        bottomPadding: bottomPadding,
                        // barHeight: barHeight,
                        barColor: backgroundColor,
                        inactiveColor: inactiveIconColor,
                        color: dropColor,
                        index: index,
                        height: height,
                        width: width,
                        seletedIndex: selectedIndex.toInt(),
                        controller: _controller,

                        unslectedIcon: item.outlinedIcon,
                        onPressed: () => _onTap(index), text: index==0?'Home':index==1?'Find Job':index==2?'My Job':'Profile',
                      ),
                    );
                  }).toList(),
                ),
              ),
              Positioned(
                top: bottomPadding+1,


                child: BuildRunningDrop(
                  itemCount: items.length,
                  controller: _controller,
                  selectedIndex: selectedIndex,
                  previousIndex: _previousIndex,
                  color: Colors.amber,
                
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
