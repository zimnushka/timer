import 'package:equatable/equatable.dart';

class TimerTypeCategory extends Equatable {
  final String name;

  const TimerTypeCategory({required this.name});

  @override
  List<Object?> get props => [name];

  factory TimerTypeCategory.fromMap(Map map) {
    return TimerTypeCategory(name: map['name'] as String);
  }
}
