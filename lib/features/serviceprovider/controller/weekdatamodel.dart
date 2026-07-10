import 'package:intl/intl.dart';

class WeekDate{
  final DateTime date;

  WeekDate({required this.date});

  String get dayName => DateFormat('EEE').format(date).toUpperCase();

  String get day => DateFormat('d').format(date);
}