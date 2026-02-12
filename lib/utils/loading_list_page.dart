import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingListPage extends StatefulWidget {
  const LoadingListPage({super.key});

  @override
  State<LoadingListPage> createState() => _LoadingListPageState();
}

class _LoadingListPageState extends State<LoadingListPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      height: MediaQuery.sizeOf(context).height * 0.95,
      width: MediaQuery.sizeOf(context).width * 0.95,
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        enabled: true,
        child: const SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.0),
              _TitlePlaceholder(width: double.infinity),
              SizedBox(height: 16.0),
              _ContentPlaceholder(lines: 3),
              SizedBox(height: 16.0),
              _TitlePlaceholder(width: 200.0),
              SizedBox(height: 16.0),
              _ContentPlaceholder(lines: 2),
              SizedBox(height: 16.0),
              _TitlePlaceholder(width: 200.0),
              SizedBox(height: 16.0),
              _ContentPlaceholder(lines: 2),
              SizedBox(height: 40.0),
              _TitlePlaceholder(width: double.infinity),
              SizedBox(height: 16.0),
              _ContentPlaceholder(lines: 3),
              SizedBox(height: 16.0),
              _TitlePlaceholder(width: 200.0),
              SizedBox(height: 16.0),
              _ContentPlaceholder(lines: 2),
              SizedBox(height: 16.0),
              _TitlePlaceholder(width: 200.0),
              SizedBox(height: 16.0),
              _ContentPlaceholder(lines: 2),
            ],
          ),
        ),
      ),
    );
  }
}

/// **Shimmer Placeholder Widgets**


class _TitlePlaceholder extends StatelessWidget {
  final double width;

  const _TitlePlaceholder({required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _ContentPlaceholder extends StatelessWidget {
  final int lines;

  const _ContentPlaceholder({required this.lines});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        lines,
            (index) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Container(
            height: 16,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }
}
