// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';

class AppColors {
  static const Color success = Color(0xff3aa693);
  static const Color white = Colors.white;
  static const Color black87 = Colors.black87;
  static const Color primaryBlack = Color(0xff343434);
  // Primary Colors
  static const Color primaryBlue = Color(0xFF5356F6);
  static const Color primaryBlue300 = Color(0x9D5356F6);

  static const Color primaryWhite = Color(0xFFFFFFFF);
  static const Color primaryGray = Color(0xFF999999);

  // Secondary Colors
  static const Color secondaryGreen = Color(0xFF3AA693);
  static const Color secondaryPurple = Color(0xFFE7E7FB); // for divider/accents
  static const Color secondaryBlue = Color(0xFF383AA7);
  static const Color secondaryGray = Color(0xFFCCCCCC);

  // Tertiary Colors
  static const Color tertiaryBlue = Color(
    0xFFB8BEFF,
  ); // Used for disabled buttons
  static const Color tertiaryGray = Color(0xFFF5F5F5); // Used for surfaces
  static const Color tertiaryPurple = Color(0xFFE7E7FB); // As border color
  static const Color tertiaryRed = Color(
    0xFFEC6253,
  ); // For error, messages, warnings
  static const Color error = Color(0xFFEC6253); // For error, messages, warnings
  static const Color tertiaryYellow = Color(0xFFF6CF54); // Secondary accent
  static const Color tertiaryGold = Color(0xFFC6A327); // For gold badges
  static const Color tertiarySilver = Color(0xFFCCCCCC); // For silver badges
  /// 0xFFBC8B43
  static const Color tertiaryBronze = Color(0xFFBC8B43); // For bronze badges
  static const Color dividerColor = Color(0xFFF0F2FF);
  static Color getColorByStatus(String status) {
    switch (status) {
      case "PENDING_CONFIRMATION":
        return const Color(0xffFF7E35);
      case "PROCESSING" || "PENDING" || "UNDER_REVIEW":
        return const Color(0xffFFDC5E);
      case "PACKING_ORDER":
        return const Color(0xff69B855);
      case "READY_TO_PICKUP":
        return const Color(0xff38C8F3);
      case "CLOSED":
        return const Color(0xff4046EC);
      case "CANCELLED" || "DECLINED" || "USER_CANCELLED":
        return const Color(0xffFB3838);
      case "SUCCESS" || "APPROVED":
        return success;
      case "ONGOING" || "PENDING":
        return primaryGray;
      default:
        return Colors.black;
    }
  }
}
