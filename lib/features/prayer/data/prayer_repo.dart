import 'dart:convert';
import 'package:http/http.dart' as http;

import 'models/prayer_day_model.dart';
import 'models/prayer_calendar_model.dart';
import 'models/qibla_model.dart';
import '../presentation/bloc/prayer_event.dart';

class PrayerRepo {
  final http.Client _client;
  PrayerRepo({http.Client? client}) : _client = client ?? http.Client();

  // مواعيد اليوم حسب المدينة
Future<PrayerDayModel> fetchTodayByCity({
  required String city,
  required String country,
  int method = 5,
}) async {
  final uri = Uri.https('api.aladhan.com', '/v1/timingsByCity', {
    'city': city,
    'country': country,
    'method': method.toString(),
  });

  int retries = 3; // عدد مرات المحاولة
  while (retries > 0) {
    final res = await _client.get(uri);
    if (res.statusCode == 200) {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      final data = body['data'] as Map<String, dynamic>;
      return PrayerDayModel.fromAladhanJson(data);
    }
    retries--;
    await Future.delayed(Duration(seconds: 2));  // الانتظار لفترة قصيرة
  }
  throw Exception('Prayer API failed after 3 retries');
}
  // تقويم ميلادي (calendarByCity)
  Future<PrayerDayModel> fetchTodayByCoordinates({
  required double lat,
  required double lng,
  int method = 5,
}) async {
  final uri = Uri.https('api.aladhan.com', '/v1/timings', {
    'latitude': lat.toString(),
    'longitude': lng.toString(),
    'method': method.toString(),
  });

  final res = await _client.get(uri);
  if (res.statusCode != 200) {
    throw Exception('Prayer API failed: ${res.statusCode}');
  }

  final body = jsonDecode(res.body) as Map<String, dynamic>;
  final data = body['data'] as Map<String, dynamic>;
  return PrayerDayModel.fromAladhanJson(data);
}
  Future<PrayerCalendarModel> fetchMonthCalendarByCity({
    required int month,
    required int year,
    required String city,
    required String country,
    int method = 4,
  }) async {
    final uri =
        Uri.https('api.aladhan.com', '/v1/calendarByCity/$year/$month', {
      'city': city,
      'country': country,
      'method': method.toString(),
    });

    final res = await _client.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Calendar API failed: ${res.statusCode}');
    }

    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final list = (body['data'] as List).cast<Map<String, dynamic>>();
    final days = list.map(PrayerDayModel.fromAladhanJson).toList();

    return PrayerCalendarModel(month: month, year: year, days: days);
  }

  // ✅ تقويم هجري (hijriCalendarByCity)
  Future<PrayerCalendarModel> fetchHijriCalendarByCity({
    required int hijriMonth,
    required int hijriYear,
    required String city,
    required String country,
    int method = 4,
  }) async {
    final uri = Uri.https(
      'api.aladhan.com',
      '/v1/hijriCalendarByCity/$hijriYear/$hijriMonth',
      {
        'city': city,
        'country': country,
        'method': method.toString(),
      },
    );

    final res = await _client.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Hijri Calendar API failed: ${res.statusCode}');
    }

    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final list = (body['data'] as List).cast<Map<String, dynamic>>();
    final days = list.map(PrayerDayModel.fromAladhanJson).toList();

    // نخزن month/year كما وصلوا (هجري)
    return PrayerCalendarModel(month: hijriMonth, year: hijriYear, days: days);
  }

  // ✅ Helper حسب النوع
  Future<PrayerCalendarModel> fetchCalendarByType({
    required CalendarType type,
    required int month,
    required int year,
    required String city,
    required String country,
    int method = 4,
  }) {
    if (type == CalendarType.hijri) {
      return fetchHijriCalendarByCity(
        hijriMonth: month,
        hijriYear: year,
        city: city,
        country: country,
        method: method,
      );
    }

    return fetchMonthCalendarByCity(
      month: month,
      year: year,
      city: city,
      country: country,
      method: method,
    );
  }

  // القبلة حسب lat/lng
  Future<QiblaModel> fetchQibla({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.https('api.aladhan.com', '/v1/qibla/$latitude/$longitude');

    final res = await _client.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Qibla API failed: ${res.statusCode}');
    }

    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final data = body['data'] as Map<String, dynamic>;
    return QiblaModel.fromAladhanJson(data);
  }
}