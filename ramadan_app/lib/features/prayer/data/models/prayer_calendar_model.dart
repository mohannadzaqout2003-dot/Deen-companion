import 'prayer_day_model.dart';

class PrayerCalendarModel {
  final int month;
  final int year;
  final List<PrayerDayModel> days;

  PrayerCalendarModel({
    required this.month,
    required this.year,
    required this.days,
  });
}