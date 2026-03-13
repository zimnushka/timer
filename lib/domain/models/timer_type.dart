import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TimerType extends Equatable {
  final String name;
  final Color color;
  final String categoryName;

  const TimerType({required this.categoryName, required this.color, required this.name});

  @override
  List<Object?> get props => [name, categoryName, color];

  factory TimerType.fromMap(Map map) {
    return TimerType(name: map['name'] as String, color: Color(map['color'] as int), categoryName: map['categoryName'] as String);
  }
}
