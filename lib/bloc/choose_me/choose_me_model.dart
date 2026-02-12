import 'package:flutter/material.dart';

class ChooseMeModel {
  final TextEditingController chooseMeController;
  ChooseMeModel():chooseMeController = TextEditingController();

  void dispose(){
    chooseMeController.dispose();
  }
}