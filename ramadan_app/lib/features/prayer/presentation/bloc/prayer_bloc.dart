import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ramadan_app/features/prayer/data/models/prayer_day_model.dart';
import 'package:ramadan_app/features/prayer/data/prayer_repo.dart';
import 'prayer_event.dart';
import 'prayer_state.dart';

class PrayerBloc extends Bloc<PrayerEvent, PrayerState> {
  final PrayerRepo repo;

  PrayerBloc({required this.repo}) : super(const PrayerState()) {
    on<PrayerStarted>(_onStarted);
    on<PrayerLoadMonth>(_onLoadMonth);
  }

  Future<void> _onStarted(PrayerStarted e, Emitter<PrayerState> emit) async {
    emit(
      state.copyWith(
        loading: true,
        monthLoading: true,
        calendarType: e.calendarType,
        clearError: true,
      ),
    );

    try {
      // 1) مواقيت اليوم
      final PrayerDayModel today = (e.lat != null && e.lng != null)
          ? await repo.fetchTodayByCoordinates(
              lat: e.lat!,
              lng: e.lng!,
              method: e.method,
            )
          : await repo.fetchTodayByCity(
              city: e.city,
              country: e.country,
              method: e.method,
            );

      // 2) الإمساكية (حسب النوع)
      final now = DateTime.now();

      // لو user مرر شهر/سنة استخدمهم، غير هيك:
      // - gregorian: month/year الحاليين
      // - hijri: افتراضي رمضان (9) على سنة "تقريبية" = now.year (انت عدّلها لاحقاً حسب شاشتك)
      final int calMonth =
          e.month ?? (e.calendarType == CalendarType.gregorian ? 2 : now.month);
      final int calYear = e.year ?? now.year;

      final monthCal = await repo.fetchCalendarByType(
        type: e.calendarType,
        month: calMonth,
        year: calYear,
        city: e.city,
        country: e.country,
        method: e.method,
      );

      // 3) القبلة (اختياري)
      if (e.lat != null && e.lng != null) {
        final qibla = await repo.fetchQibla(
          latitude: e.lat!,
          longitude: e.lng!,
        );

        emit(
          state.copyWith(
            loading: false,
            monthLoading: false,
            today: today,
            monthCalendar: monthCal,
            qibla: qibla,
            clearError: true,
          ),
        );
      } else {
        emit(
          state.copyWith(
            loading: false,
            monthLoading: false,
            today: today,
            monthCalendar: monthCal,
            clearError: true,
          ),
        );
      }
    } catch (err) {
      emit(
        state.copyWith(
          loading: false,
          monthLoading: false,
          error: err.toString(),
        ),
      );
    }
  }

  Future<void> _onLoadMonth(
    PrayerLoadMonth e,
    Emitter<PrayerState> emit,
  ) async {
    emit(
      state.copyWith(
        monthLoading: true,
        calendarType: e.calendarType,
        clearError: true,
      ),
    );

    try {
      final cal = await repo.fetchCalendarByType(
        type: e.calendarType,
        month: e.month,
        year: e.year,
        city: e.city,
        country: e.country,
        method: e.method,
      );

      emit(
        state.copyWith(
          monthLoading: false,
          monthCalendar: cal,
          clearError: true,
        ),
      );
    } catch (err) {
      emit(state.copyWith(monthLoading: false, error: err.toString()));
    }
  }
}
