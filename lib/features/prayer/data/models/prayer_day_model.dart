class PrayerDayModel {
  final DateTime date;
  final Map<String, String> timings; // Fajr, Dhuhr, Asr, Maghrib, Isha

  PrayerDayModel({
    required this.date,
    required this.timings,
  });

  static String _cleanTime(String raw) {
    // مثال: "04:58 (EET)" => "04:58"
    final t = raw.trim();
    final i = t.indexOf(' ');
    return (i == -1) ? t : t.substring(0, i);
  }

  factory PrayerDayModel.fromAladhanJson(Map<String, dynamic> json) {
    final dateStamp = (json['date']?['timestamp'] ?? '0').toString();
    final ts = int.tryParse(dateStamp) ?? 0;
    final date = DateTime.fromMillisecondsSinceEpoch(ts * 1000);

    final timings = (json['timings'] as Map<String, dynamic>? ?? {});
    final map = <String, String>{
      'Fajr': _cleanTime((timings['Fajr'] ?? '').toString()),
      'Dhuhr': _cleanTime((timings['Dhuhr'] ?? '').toString()),
      'Asr': _cleanTime((timings['Asr'] ?? '').toString()),
      'Maghrib': _cleanTime((timings['Maghrib'] ?? '').toString()),
      'Isha': _cleanTime((timings['Isha'] ?? '').toString()),
    };

    return PrayerDayModel(date: date, timings: map);
  }
}