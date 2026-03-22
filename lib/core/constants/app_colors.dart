import 'package:flutter/material.dart';

/// Semantic colors that live outside the theme palette.
///
/// These are used in places where the theme palette doesn't reach (e.g.
/// Fluttertoast backgrounds) or where a dark-mode-aware constant is needed
/// independent of ThemeData.
class AppColors {
  AppColors._();

  // ── Toast backgrounds ──────────────────────────────────────────────────────

  static const Color toastSuccess = Color(0xFF00696E);
  static const Color toastError = Color(0xFFBA1A1A);
  static const Color toastInfo = Color(0xFF005EB1);

  // ── Glass nav bar dark overlay ─────────────────────────────────────────────

  static const Color darkNavOverlay = Color(0xCC17314B);
}
