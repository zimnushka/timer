import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppTheme extends Equatable {
  AppTheme({
    this.colorError = Colors.red,
    this.colorAccent = const Color(0xFF97A55D),
    this.colorBackground = Colors.white,
    this.colorCard = const Color(0xFFF9F9F7),
    this.colorText = const Color(0xFF313131),
  }) : styleHeader = TextStyle(fontWeight: FontWeight.w500, fontSize: 25, color: colorText),
       styleHeaderBig = TextStyle(fontWeight: FontWeight.w500, fontSize: 40, color: colorText),
       styleParagraph1Exp = TextStyle(fontWeight: FontWeight.w300, fontSize: 19, color: colorText),
       styleParagraph1Medium = TextStyle(fontWeight: FontWeight.w500, fontSize: 19, color: colorText),
       styleParagraph2Exp = TextStyle(fontWeight: FontWeight.w300, fontSize: 15, color: colorText),
       styleParagraph2Medium = TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: colorText),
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
  final TextStyle styleHeaderBig;
  final TextStyle styleParagraph1Exp;
  final TextStyle styleParagraph1Medium;
  final TextStyle styleParagraph2Exp;
  final TextStyle styleParagraph2Medium;
  final TextStyle styleInfoExp;
  final TextStyle styleInfoMedium;

  @override
  List<Object?> get props => [colorAccent, colorBackground, colorCard, colorText, colorError];
}
