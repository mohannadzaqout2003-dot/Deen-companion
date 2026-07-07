import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/prayer_bloc.dart';
import '../bloc/prayer_state.dart';

class RamadanCalendarSheet extends StatelessWidget {
  final String city;
  final String country;

  const RamadanCalendarSheet({
    super.key,
    required this.city,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<PrayerBloc, PrayerState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Text('الإمساكية', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                    const Spacer(),
                    Text('$city • $country', style: TextStyle(color: Colors.black.withOpacity(.6))),
                  ],
                ),
                const SizedBox(height: 12),

                if (state.monthLoading && state.monthCalendar == null)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  )
                else if (state.monthCalendar == null)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('لم يتم تحميل التقويم بعد.'),
                  )
                else
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.55,
                    child: ListView.separated(
                      itemCount: state.monthCalendar!.days.length,
                      separatorBuilder: (_, _) => Divider(color: Colors.black.withOpacity(.06)),
                      itemBuilder: (context, i) {
                        final day = state.monthCalendar!.days[i];
                        final fajr = day.timings['Fajr'] ?? '';
                        final maghrib = day.timings['Maghrib'] ?? '';
                        return ListTile(
                          title: Text(
                            '${day.date.day}/${day.date.month}',
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                          subtitle: Text('السحور/الفجر: $fajr   •   الإفطار/المغرب: $maghrib'),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}