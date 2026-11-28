import 'package:flutter/material.dart';

class ColorPalette {
    static const Color background = Color(0xFFF8FAFC);
    static const Color white = Color(0xFFFFFFFF);
    static const Color textBlack = Color(0xFF000000);
    static const Color textDark = Color(0xFF0F172A);
    static const Color textMuted = Color(0xFF94A3B8);
    static const Color taskTitle = Color(0xFF17212D);
    static const Color subtitle = Color(0xFF475666);
    static const Color caption = Color(0xFF647180);
    static const Color border = Color(0xFFDFDFDF);
    static const Color link = Color(0xFF7773E8);

    // Warna Utama
    static const Color circle = Color(0xFF75EAFF);
    static const Color primary = Color(0xBF75EAFF);

    // Warna Menu Prioritas
    static const Color red = Color(0xFFF87171);
    static const Color orange = Color(0xFFF59E0B);
    static const Color green = Color(0xFF22C55E);
    static const Color greenBg = Color(0xFFBBF7D0);
    static const Color highBg = Color(0xFFFF7777);
    static const Color highText = Color(0xFFB33742);
    static const Color lowBg = Color(0xFFC6F2B6);
    static const Color lowText = Color(0xFF10B981);
    static const Color inputBorderSlate = Color(0xFFCBD5E1);
    static const Color mediumColor = Color(0xFFF59E0B);
    static const Color mediumBgLight = Color(0xFFFEF3C7);
    }

class AppTheme {
    static ThemeData get lightTheme {
        return ThemeData (
            useMaterial3: true,
            scaffoldBackgroundColor: ColorPalette.background,
            colorScheme: ColorScheme.fromSeed(seedColor: ColorPalette.circle),
            inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: ColorPalette.white,
                hintStyle: const TextStyle(color: ColorPalette.textMuted, fontSize: 14),
                contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: const BorderSide(color: ColorPalette.border, width: 2.0),
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: const BorderSide(color: ColorPalette.circle, width: 2.0),
                ),
            ),
        );
    }
}