import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color facebookBlue = Color(0xFF6A3DB8);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFF0F2F5);
  static const Color background = Color(0xFFF0F2F5);
}

const Color FB_DARK_PRIMARY = Color(0xFF6A3DB8);

String avatarFor(String name) => name == 'Sam Chiong'
    ? 'assets/icons/tiger.jpg'
    : 'https://picsum.photos/id/1060/200/200';