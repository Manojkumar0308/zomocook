import 'package:flutter/material.dart';

class EducationModel {
  final TextEditingController title;

  final TextEditingController from;
  final TextEditingController to;

  final TextEditingController shortDetail;

  EducationModel()
    : title = TextEditingController(),

      from = TextEditingController(),
      to = TextEditingController(),

      shortDetail = TextEditingController();

  void dispose() {
    title.dispose();
    from.dispose();
    to.dispose();

    shortDetail.dispose();
  }
}
