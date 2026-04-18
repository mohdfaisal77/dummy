import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  //  Headings
  static TextStyle heading = TextStyle(
    color: AppColors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle subHeading = TextStyle(
    color: AppColors.white70,
    fontSize: 14,
  );

  //  Button Text
  static TextStyle buttonText = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    fontSize: 14,
  );
  //  Input Text
  static TextStyle inputText = TextStyle(
    color: AppColors.white,
    fontSize: 14,
  );
  static TextStyle dashboardHeading = TextStyle(
    color: AppColors.white,
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static TextStyle hintText = TextStyle(
    color: AppColors.white60,
    fontSize: 14,
  );

  //  Small Text
  static TextStyle smallText = TextStyle(
    color: AppColors.white70,
    fontSize: 12,
  );

  //  Padding
  static EdgeInsets screenPadding = EdgeInsets.all(16);

  static EdgeInsets cardPadding = EdgeInsets.all(20);

  //  Border Radius
  static BorderRadius cardRadius = BorderRadius.circular(20);
  static BorderRadius buttonRadius = BorderRadius.circular(12);
}