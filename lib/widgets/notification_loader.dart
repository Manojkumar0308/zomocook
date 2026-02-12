import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../utils/app_color.dart';

class NotificationShimmerItem extends StatelessWidget {
  const NotificationShimmerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
      
padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.85),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.5),
              blurRadius: 30,
              spreadRadius: 5,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 30,
              spreadRadius: 5,
              offset: const Offset(0, 10),
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.5),
            width: 1,
          ),
          // Glass effect
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.9),
              Colors.white.withOpacity(0.7),
            ],
            stops: const [0.1, 1],
          ),
        ),
        child: SizedBox(
          height: 50,
width: 50,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(

              children: [
                // Spinning loader
                Center(child: CircularProgressIndicator(strokeWidth: 2,color: AppColor.appBlueClr,),  ),


            SizedBox(height:10,),
                // Loading text
                const Text(
                  'Loading.....',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}