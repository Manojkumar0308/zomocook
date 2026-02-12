import 'package:flutter/material.dart';

class SocialMediaModel {

  final TextEditingController url;
  final TextEditingController ddController;


  SocialMediaModel()
      : url = TextEditingController(),ddController= TextEditingController();

void dispose(){
  url.dispose();
ddController.dispose();
}

}