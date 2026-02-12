import 'package:flutter/material.dart';

class GapV extends StatelessWidget {
  final double h;
  const GapV(this.h, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: MediaQuery.of(context).size.height * h);
  }
}

class GapH extends StatelessWidget {
  final double w;
  const GapH(this.w, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: MediaQuery.of(context).size.width * w);
  }
}
