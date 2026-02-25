import 'dart:convert';
import 'package:http/http.dart' as http;

class PageAyah {
  final int surahNumber;
  final int numberInSurah;
  final String text;

  PageAyah({
    required this.surahNumber,
    required this.numberInSurah,
    required this.text,
  });

  factory PageAyah.fromJson(Map<String, dynamic> json) {
    final surah = json['surah'] as Map<String, dynamic>;
    return PageAyah(
      surahNumber: surah['number'] as int,
      numberInSurah: json['numberInSurah'] as int,
      text: (json['text'] ?? '') as String,
    );
  }
}

class QuranPagesApi {
  Future<List<PageAyah>> fetchPage(int pageNumber) async {
    final uri = Uri.parse('https://api.alquran.cloud/v1/page/$pageNumber/quran-uthmani');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to load page $pageNumber (${res.statusCode})');
    }

    final decoded = jsonDecode(res.body) as Map<String, dynamic>;
    final data = decoded['data'] as Map<String, dynamic>;
    final ayahs = (data['ayahs'] as List).cast<Map<String, dynamic>>();
    return ayahs.map(PageAyah.fromJson).toList();
  }
}