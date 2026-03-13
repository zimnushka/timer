import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppTheme extends Equatable {
  AppTheme({
    this.colorError = Colors.red,
    this.colorAccent = Colors.pink,
    this.colorBackground = Colors.white,
    this.colorCard = const Color.fromARGB(255, 216, 216, 216),
    this.colorText = Colors.black,
  }) : styleHeader = TextStyle(fontWeight: FontWeight.w500, fontSize: 25, color: colorText),
       styleParagraphExp = TextStyle(fontWeight: FontWeight.w300, fontSize: 15, color: colorText),
       styleParagraphMedium = TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: colorText),
       styleInfoExp = TextStyle(fontWeight: FontWeight.w300, fontSize: 12, color: colorText),
       styleInfoMedium = TextStyle(fontWeight: FontWeight.w500, fontSize: 12, color: colorText);

  factory AppTheme.dark() {
    return AppTheme(colorError: Colors.red, colorAccent: Colors.pink, colorBackground: Colors.black, colorCard: Colors.grey, colorText: Colors.white);
  }

  bool get isDark => this == AppTheme.dark();

  final Color colorBackground;
  final Color colorText;
  final Color colorCard;
  final Color colorAccent;
  final Color colorError;

  final TextStyle styleHeader;
  final TextStyle styleParagraphExp;
  final TextStyle styleParagraphMedium;
  final TextStyle styleInfoExp;
  final TextStyle styleInfoMedium;

  @override
  List<Object?> get props => [colorAccent, colorBackground, colorCard, colorText, colorError];
}
