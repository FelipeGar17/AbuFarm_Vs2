import 'package:flutter/material.dart';

class Responsive {
  static double width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }
  
  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
  
  static double textScale(BuildContext context) {
    return MediaQuery.textScalerOf(context).scale(1.0);
  }
  
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }
  
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600 && 
           MediaQuery.of(context).size.width < 1024;
  }
  
  // Escala responsive para padding y tamaños
  static double scale(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    return size * (width / 375); // 375 es el ancho base (iPhone 11)
  }
}
