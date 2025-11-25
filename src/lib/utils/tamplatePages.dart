// ultils/tamplatePages.dart
//
import 'package:flutter/material.dart';

class TemplatePage {
  final Widget? header;
  final Widget body;
  final Widget? footer;

  // Construtor
  TemplatePage({
    this.header,
    required this.body,
    this.footer,
  });
}
