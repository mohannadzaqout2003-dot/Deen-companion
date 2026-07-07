import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ramadan_app/features/prayer/presentation/bloc/prayer_bloc.dart';
import 'package:ramadan_app/features/prayer/presentation/bloc/prayer_event.dart';
import 'package:ramadan_app/features/prayer/presentation/bloc/prayer_state.dart';
import 'package:ramadan_app/features/prayer/presentation/widgets/prayer_header_card.dart';
import 'package:ramadan_app/features/prayer/presentation/widgets/prayer_times_card.dart';
import 'package:ramadan_app/features/prayer/presentation/widgets/qibla_card.dart';
import 'package:ramadan_app/features/prayer/presentation/widgets/ramadan_calendar_sheet.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const city = 'Nablus';
    const country = 'Palestine';
    const lat = 32.2211;
    const lng = 35.2544;
    // ✅ رمضان = الشهر الهجري 9
    const ramadanHijriMonth = 9;

    // ✅ مؤقتاً (بدنا نخليها من Settings لاحقاً)
    // غيّرها لو بدك
    const ramadanHijriYear = 1446;

    return BlocProvider(
      create: (_) => PrayerBloc(repo: context.read())
        ..add(
          const PrayerStarted(
            city: city,
            country: country,
            lat: lat,
            lng: lng,
            method: 5,
            calendarType: CalendarType.hijri,
            month: ramadanHijriMonth,
            year: ramadanHijriYear,
          ),
        ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الصلاة'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocBuilder<PrayerBloc, PrayerState>(
          builder: (context, state) {
            if (state.loading && state.today == null) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.error != null && state.today == null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'حدث خطأ:\n${state.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            final today = state.today;
            if (today == null) {
              return const Center(child: Text('لا توجد بيانات متاحة حالياً'));
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
              children: [
                PrayerHeaderCard(
                  title: 'مواعيد الصلاة',
                  subtitle: '$city • ',
                  onOpenCalendar: () {
                    // ✅ افتح إمساكية رمضان الهجرية
                    context.read<PrayerBloc>().add(
                      const PrayerLoadMonth(
                        month: ramadanHijriMonth,
                        year: ramadanHijriYear,
                        city: city,
                        country: country,
                        calendarType: CalendarType.hijri,
                      ),
                    );

                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      showDragHandle: true,
                      builder: (_) => BlocProvider.value(
                        value: context.read<PrayerBloc>(),
                        child: const RamadanCalendarSheet(
                          city: city,
                          country: country,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),

                PrayerTimesCard(timings: today.timings),
                const SizedBox(height: 12),

                QiblaCard(
                  qiblaDegrees: state.qibla?.direction,
                  onRequestGps: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'لاحقًا نضيف GPS للحصول على القبلة تلقائيًا ✅',
                        ),
                      ),
                    );
                  },
                ),

                if (state.error != null) ...[
                  const SizedBox(height: 12),
                  Text(state.error!, style: TextStyle(color: Colors.redAccent)),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
