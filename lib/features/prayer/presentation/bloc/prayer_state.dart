import 'package:equatable/equatable.dart';
import 'package:ramadan_app/features/prayer/data/models/prayer_calendar_model.dart';
import 'package:ramadan_app/features/prayer/data/models/prayer_day_model.dart';
import 'package:ramadan_app/features/prayer/data/models/qibla_model.dart';
import 'prayer_event.dart';

class PrayerState extends Equatable {
  final bool loading;
  final PrayerDayModel? today;
  final QiblaModel? qibla;

  final bool monthLoading;
  final PrayerCalendarModel? monthCalendar;

  final CalendarType calendarType;

  final String? error;

  const PrayerState({
    this.loading = false,
    this.today,
    this.qibla,
    this.monthLoading = false,
    this.monthCalendar,
    this.calendarType = CalendarType.gregorian,
    this.error,
  });

  PrayerState copyWith({
    bool? loading,
    PrayerDayModel? today,
    QiblaModel? qibla,
    bool? monthLoading,
    PrayerCalendarModel? monthCalendar,
    CalendarType? calendarType,
    String? error,
    bool clearError = false,
  }) {
    return PrayerState(
      loading: loading ?? this.loading,
      today: today ?? this.today,
      qibla: qibla ?? this.qibla,
      monthLoading: monthLoading ?? this.monthLoading,
      monthCalendar: monthCalendar ?? this.monthCalendar,
      calendarType: calendarType ?? this.calendarType,
      error: clearError ? null : error,
    );
  }

  @override
  List<Object?> get props =>
      [loading, today, qibla, monthLoading, monthCalendar, calendarType, error];
}