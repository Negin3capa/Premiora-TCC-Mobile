// const/colors.dart
//
import 'package:flutter/material.dart';

class DarkMode {
  /* Cores Principais - Default Dark */
  static const colorPrimary = Color(0xFFFF606B);
  static const colorPrimaryHover = Color(0xFFE63946);
  static const colorPrimaryLight = Color(0xFFFFE8E9);

  /* Cores de Fundo - Default Dark */
  static const colorBgPrimary = Color(0xFF0D0D0D);
  static const colorBgSecondary = Color(0xFF121212);
  static const colorBgTertiary = Color(0xFF1A1A1A);
  static const colorBgHover = Color(0xFF1A1A1A);
  static const colorBgDark = Color(0xFF000000);

  /* Cores de Texto - Default Dark */
  static const colorTextPrimary = Color(0xFFFFFFFF);
  static const colorTextSecondary = Color(0xFFDADADA);
  static const colorTextTertiary = Color(0xFF666666);

  /* Cores de Borda - Default Dark */
  static const colorBorderLight = Color(0xFF1A1A1A);
  static const colorBorderMedium = Color(0xFF343536);
  static const colorBorderDark = Color(0xFF2F3336);

  /* Cores de Estado */
  static const colorSuccess = Color(0xFF46A758);
  static const colorError = Color(0xFFE5484D);
  static const colorWarning = Color(0xFFF76707);
  static const colorInfo = Color(0xFF0090FF);

  /* Cores de Interação */
  static const colorLike = Color(0xFFFF424D);
  static const colorComment = Color(0xFF0079D3);
  static const colorShare = Color(0xFF7C7C7C);
}

class LightMode {
  //
  static const colorPrimary = Color(0xFFFF606B);
  static const colorPrimaryHover = Color(0xFFFF9E99);
  static const colorPrimaryLight = Color(0xFFFFF0F0);

  //
  static const colorBgPrimary = Color(0xFFFFFFFF);
  static const colorBgSecondary = Color(0xFFF8F9FA);
  static const colorBgTertiary = Color(0xFFE9ECEF);
  static const colorBgHover = Color(0xFFDEE2E6);
  static const colorBgDark = Color(0xFFCED4DA);

  //
  static const colorTextPrimary = Color(0xFF212529);
  static const colorTextSecondary = Color(0xFF495057);
  static const colorTextTertiary = Color(0xFF868E96);

  //
  static const colorBorderLight = Color(0xFFE9ECEF);
  static const colorBorderMedium = Color(0xFFDEE2E6);
  static const colorBorderDark = Color(0xFFCED4DA);

  /* Cores de Estado */
  static const colorSuccess = Color(0xFF46A758);
  static const colorError = Color(0xFFE5484D);
  static const colorWarning = Color(0xFFF76707);
  static const colorInfo = Color(0xFF0090FF);

  /* Cores de Interação */
  static const colorLike = Color(0xFFFF424D);
  static const colorComment = Color(0xFF0079D3);
  static const colorShare = Color(0xFF7C7C7C);
}

/* Sombras */
const shadowSm = [
  BoxShadow(
    blurRadius: 2,
    offset: Offset(0, 1),
    color: Color.fromRGBO(0, 0, 0, 0.05),
  ),
];
const shadowMd = [
  BoxShadow(
    blurRadius: 6,
    offset: Offset(0, 4),
    color: Color.fromRGBO(0, 0, 0, 0.07),
  ),
];
const shadowLg = [
  BoxShadow(
    blurRadius: 15,
    offset: Offset(0, 10),
    color: Color.fromRGBO(0, 0, 0, 0.10),
  ),
];
const shadowXl = [
  BoxShadow(
    blurRadius: 25,
    offset: Offset(0, 20),
    color: Color.fromRGBO(0, 0, 0, 0.15),
  ),
];
