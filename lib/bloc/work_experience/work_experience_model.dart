import 'package:flutter/material.dart';

class WorkExperienceModel {
  final TextEditingController companyName;
  final TextEditingController workplace;
  final TextEditingController role;
  final TextEditingController experience;
  final TextEditingController position;
  final TextEditingController from;
  final TextEditingController to;
  final TextEditingController jobProfile;
  final TextEditingController shortDetail;

  WorkExperienceModel()
      : companyName = TextEditingController(),
        workplace = TextEditingController(),
        role = TextEditingController(),
        experience = TextEditingController(),
        position = TextEditingController(),
        from = TextEditingController(),
        to = TextEditingController(),
        jobProfile = TextEditingController(),
        shortDetail = TextEditingController();

  void dispose() {
    companyName.dispose();
    workplace.dispose();
    role.dispose();
    experience.dispose();
    position.dispose();
    from.dispose();
    to.dispose();
    jobProfile.dispose();
    shortDetail.dispose();
  }
}