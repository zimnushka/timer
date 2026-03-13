import 'package:equatable/equatable.dart';

class TimerData extends Equatable {
  final DateTime startTime;
  final DateTime? stopTime;
  final String typeName;

  const TimerData({required this.startTime, this.stopTime, required this.typeName});

  @override
  List<Object?> get props => [startTime, stopTime, typeName];

  factory TimerData.fromMap(Map map) {
    return TimerData(
      startTime: DateTime.parse(map['startTime'] as String),
      stopTime: DateTime.parse(map['stopTime'] ?? ''),
      typeName: map['typeName'] as String,
    );
  }
}
