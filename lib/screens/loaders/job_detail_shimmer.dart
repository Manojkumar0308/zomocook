import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../utils/app_color.dart';
import '../../utils/dimension.dart';
import '../../utils/space.dart';


class JobsDetailsShimmer extends StatelessWidget {
  const JobsDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(

      body: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _section(context, child: _header()),
              _section(context, child: _description()),
              _section(context, child: _list(5)),
              _section(context, child: _list(4)),
              _section(context, child: _list(5)),
              GapV(0.1),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: hrScreenPad(context),
          right: hrScreenPad(context),
          bottom: height * 0.015,
        ),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }


  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _box(40, 40, radius: 8),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(14, double.infinity),
                  const SizedBox(height: 6),
                  _box(12, 120),
                  const SizedBox(height: 6),
                  _box(12, 180),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _box(20, 70, radius: 4),
            const SizedBox(width: 10),
            _box(20, 80, radius: 4),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _box(14, double.infinity)),
            const SizedBox(width: 20),
            Expanded(child: _box(14, double.infinity)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _box(14, double.infinity)),
            const SizedBox(width: 20),
            Expanded(child: _box(14, double.infinity)),
          ],
        ),
      ],
    );
  }


  Widget _description() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _box(16, 160),
        const SizedBox(height: 10),
        _box(12, double.infinity),
        const SizedBox(height: 6),
        _box(12, double.infinity),
        const SizedBox(height: 6),
        _box(12, 250),
      ],
    );
  }


  Widget _list(int count) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        count,
            (index) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              _box(16, 16, radius: 8),
              const SizedBox(width: 12),
              Expanded(child: _box(14, double.infinity)),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= SECTION WRAPPER =================
  Widget _section(BuildContext context, {required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: EdgeInsets.symmetric(
        horizontal: hrScreenPad(context),
        vertical: 16,
      ),
      color: AppColor.white,
      child: child,
    );
  }

  /// ================= BASIC SHIMMER BOX =================
  Widget _box(double height, double width, {double radius = 6}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
