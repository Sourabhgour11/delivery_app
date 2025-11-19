import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonSnackBar {
  static void show({
    required String message,
    String title = "",
    SnackType type = SnackType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final snackStyle = _snackStyle(type);

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: snackStyle["color"],
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      icon: Icon(
        snackStyle["icon"],
        color: Colors.white,
      ),
      duration: duration,
      maxWidth: Get.width * 0.95,
    );
  }

  static Map<String, dynamic> _snackStyle(SnackType type) {
    switch (type) {
      case SnackType.success:
        return {
          "icon": Icons.check_circle,
          "color": Colors.green,
        };
      case SnackType.error:
        return {
          "icon": Icons.error,
          "color": Colors.red,
        };
      case SnackType.warning:
        return {
          "icon": Icons.warning_amber_rounded,
          "color": Colors.orange,
        };
      default:
        return {
          "icon": Icons.info_outline,
          "color": Colors.blue,
        };
    }
  }
}

enum SnackType { success, error, warning, info }
