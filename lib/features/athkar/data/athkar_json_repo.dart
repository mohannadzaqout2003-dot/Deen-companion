import 'dart:convert';
import 'package:flutter/services.dart';

class AthkarJsonRepo {
  Future<Map<String, dynamic>> _load() async {
    final s = await rootBundle.loadString('assets/athkar/athkar.json');
    return jsonDecode(s) as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> fetchCategories() async {
    final data = await _load();

    // خريطة ترجمة مفاتيح الـ JSON لعنوان عربي
    const titles = {
      'morning': 'أذكار الصباح',
      'evening': 'أذكار المساء',
      'sleep': 'أذكار النوم',
      'after_prayer': 'أذكار بعد الصلاة',
    };

    final keys = data.keys.toList();

    return keys.map((k) {
      return {'id': k, 'title': titles[k] ?? k};
    }).toList();
  }

  Stream<List<Map<String, dynamic>>> streamItems(String categoryId) async* {
    final data = await _load();
    final list = (data[categoryId] as List?) ?? [];

    // لازم كل عنصر يكون Map<String, dynamic>
    yield list.cast<Map<String, dynamic>>();
  }
}
