import 'package:equatable/equatable.dart';

enum CalendarType { gregorian, hijri }

sealed class PrayerEvent extends Equatable {
  const PrayerEvent();
  @override
  List<Object?> get props => [];
}

class PrayerStarted extends PrayerEvent {
  final String city;
  final String country;

  /// طريقة الحساب في Aladhan (مثلاً 4 = Umm Al-Qura)
  final int method;

  /// نوع الإمساكية (ميلادي أو هجري)
  final CalendarType calendarType;

  /// الشهر/السنة للإمساكية (اختياري)
  /// - لو hijri: رمضان = month 9
  /// - لو null: بنجيب الشهر الحالي (ميلادي أو هجري حسب النوع)
  final int? month;
  final int? year;

  /// القبلة (اختياري)
  final double? lat;
  final double? lng;

  const PrayerStarted({
    required this.city,
    required this.country,
    this.method = 4,
    this.calendarType = CalendarType.gregorian,
    this.month,
    this.year,
    this.lat,
    this.lng,
  });

  @override
  List<Object?> get props =>
      [city, country, method, calendarType, month, year, lat, lng];
}

class PrayerLoadMonth extends PrayerEvent {
  final int month;
  final int year;
  final String city;
  final String country;
  final int method;
  final CalendarType calendarType;

  const PrayerLoadMonth({
    required this.month,
    required this.year,
    required this.city,
    required this.country,
    this.method = 5,
    this.calendarType = CalendarType.gregorian,
  });

  @override
  List<Object?> get props => [month, year, city, country, method, calendarType];
}