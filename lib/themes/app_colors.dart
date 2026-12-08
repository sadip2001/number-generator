import 'package:flutter/material.dart';

class AppColors {
  static const paper = Color(0xFFF4EFE6);     
  static const surface = Color(0xFFFFFCF5);   
  static const ink = Color(0xFF1F2933);       
  static const accent = Color(0xFFF2B632);   
  static const correct = Color(0xFF2F6F4E);
  static const incorrect = Color(0xFFB5442F);

  static const hardShadow = BoxShadow(
    color: ink,
    offset: Offset(4, 4),
    blurRadius: 0,
  );
}