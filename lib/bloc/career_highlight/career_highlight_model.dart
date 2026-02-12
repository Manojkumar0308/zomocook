import 'package:flutter/material.dart';

class CareerHighlightModel {
  final TextEditingController careerHighlightController;
  CareerHighlightModel():careerHighlightController = TextEditingController();

  void dispose(){
    careerHighlightController.dispose();
  }
}