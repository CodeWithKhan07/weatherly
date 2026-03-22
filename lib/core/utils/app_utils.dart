import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:weatherly/core/constants/app_colors.dart';

class AppUtils {
  AppUtils._();

  static void showSuccessToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.toastSuccess,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  static void showErrorToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.toastError,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  static void showInfoToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.toastInfo,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  static void cancelToast() => Fluttertoast.cancel();
}

class LocationIdGenerator {
  static String generate(double lat, double lng) {
    final normalized = '${lat.toStringAsFixed(6)}_${lng.toStringAsFixed(6)}';
    return sha1.convert(utf8.encode(normalized)).toString();
  }
}
