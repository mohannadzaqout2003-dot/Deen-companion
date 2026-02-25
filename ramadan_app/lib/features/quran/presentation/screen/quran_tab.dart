import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final TextEditingController _search = TextEditingController();

  static const _kLastSurahNumberKey = 'last_surah_number';
  static const _kLastAyahIndexKey = 'last_ayah_index';

  int? _lastSurahNumber;
  int _lastAyahIndex = 1;

  final List<_SurahItem> _allSurahs = const [
    _SurahItem(number: 1, nameAr: 'الفاتحة', nameEn: 'Al-Fatiha', ayahCount: 7),
    _SurahItem(
      number: 2,
      nameAr: 'البقرة',
      nameEn: 'Al-Baqarah',
      ayahCount: 286,
    ),
    _SurahItem(
      number: 3,
      nameAr: 'آل عمران',
      nameEn: 'Aal-E-Imran',
      ayahCount: 200,
    ),
    _SurahItem(number: 4, nameAr: 'النساء', nameEn: 'An-Nisa', ayahCount: 176),
    _SurahItem(
      number: 5,
      nameAr: 'المائدة',
      nameEn: 'Al-Ma’idah',
      ayahCount: 120,
    ),
    _SurahItem(
      number: 6,
      nameAr: 'الأنعام',
      nameEn: 'Al-An’am',
      ayahCount: 165,
    ),
    _SurahItem(
      number: 7,
      nameAr: 'الأعراف',
      nameEn: 'Al-A’raf',
      ayahCount: 206,
    ),
    _SurahItem(number: 8, nameAr: 'الأنفال', nameEn: 'Al-Anfal', ayahCount: 75),
    _SurahItem(
      number: 9,
      nameAr: 'التوبة',
      nameEn: 'At-Tawbah',
      ayahCount: 129,
    ),
    _SurahItem(number: 10, nameAr: 'يونس', nameEn: 'Yunus', ayahCount: 109),
    _SurahItem(number: 11, nameAr: 'هود', nameEn: 'Hud', ayahCount: 123),
    _SurahItem(number: 12, nameAr: 'يوسف', nameEn: 'Yusuf', ayahCount: 111),
    _SurahItem(number: 13, nameAr: 'الرعد', nameEn: 'Ar-Ra’d', ayahCount: 43),
    _SurahItem(number: 14, nameAr: 'إبراهيم', nameEn: 'Ibrahim', ayahCount: 52),
    _SurahItem(number: 15, nameAr: 'الحجر', nameEn: 'Al-Hijr', ayahCount: 99),
    _SurahItem(number: 16, nameAr: 'النحل', nameEn: 'An-Nahl', ayahCount: 128),
    _SurahItem(
      number: 17,
      nameAr: 'الإسراء',
      nameEn: 'Al-Isra',
      ayahCount: 111,
    ),
    _SurahItem(number: 18, nameAr: 'الكهف', nameEn: 'Al-Kahf', ayahCount: 110),
    _SurahItem(number: 19, nameAr: 'مريم', nameEn: 'Maryam', ayahCount: 98),
    _SurahItem(number: 20, nameAr: 'طه', nameEn: 'Ta-Ha', ayahCount: 135),
  ];

  @override
  void initState() {
    super.initState();
    _loadLastRead();
  }

  Future<void> _loadLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getInt(_kLastSurahNumberKey);
    final ayah = prefs.getInt(_kLastAyahIndexKey) ?? 1;
    setState(() {
      _lastSurahNumber = last;
      _lastAyahIndex = ayah;
    });
  }

  Future<void> _saveLastRead({
    required int surahNumber,
    required int ayahIndex,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kLastSurahNumberKey, surahNumber);
    await prefs.setInt(_kLastAyahIndexKey, ayahIndex);
    setState(() {
      _lastSurahNumber = surahNumber;
      _lastAyahIndex = ayahIndex;
    });
  }

  _SurahItem _byNumber(int number) {
    return _allSurahs.firstWhere(
      (s) => s.number == number,
      orElse: () => _allSurahs.first,
    );
  }

  List<_SurahItem> get _filtered {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) return _allSurahs;

    return _allSurahs.where((s) {
      final ar = s.nameAr
          .replaceAll('أ', 'ا')
          .replaceAll('إ', 'ا')
          .replaceAll('آ', 'ا');
      final query = q
          .replaceAll('أ', 'ا')
          .replaceAll('إ', 'ا')
          .replaceAll('آ', 'ا');
      return ar.contains(query) ||
          s.nameEn.toLowerCase().contains(q) ||
          s.number.toString() == q;
    }).toList();
  }

  Future<void> _openSurah(_SurahItem surah, {int startAyah = 1}) async {
    await _saveLastRead(surahNumber: surah.number, ayahIndex: startAyah);

    if (!mounted) return;
    Navigator.pushNamed(
      context,
      '/surah',
      arguments: {
        'number': surah.number,
        'nameAr': surah.nameAr,
        'nameEn': surah.nameEn,
        'ayahCount': surah.ayahCount,
        'startAyah': startAyah,
      },
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lastSurah = _lastSurahNumber == null
        ? null
        : _byNumber(_lastSurahNumber!);

    return Column(
      children: [
        const _TabAppBar(title: 'القرآن الكريم'),
        Expanded(
          child: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 380;
                final pad = isSmall ? 16.0 : 20.0;

                return ListView(
                  padding: EdgeInsets.fromLTRB(pad, 14, pad, 18),
                  children: [
                    _QuranHeroCard(
                      title: lastSurah == null
                          ? 'ابدأ القراءة'
                          : 'متابعة القراءة',
                      subtitle: lastSurah == null
                          ? 'ابدأ من الفاتحة أو اختر سورة من القائمة 📖'
                          : 'آخر قراءة: ${lastSurah.nameAr} • آية $_lastAyahIndex',
                      onTap: () {
                        if (lastSurah == null) {
                          _openSurah(_allSurahs.first, startAyah: 1);
                        } else {
                          _openSurah(lastSurah, startAyah: _lastAyahIndex);
                        }
                      },
                    ),
                    const SizedBox(height: 14),

                    _SearchField(
                      controller: _search,
                      onChanged: (_) => setState(() {}),
                      onClear: () {
                        _search.clear();
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 14),

                    _SectionTitle(
                      title: 'السور',
                      subtitle: 'اضغط على السورة للفتح',
                      trailing: Text(
                        '${_filtered.length} سورة',
                        style: TextStyle(color: Colors.black.withOpacity(.6)),
                      ),
                    ),
                    const SizedBox(height: 10),

                    ..._filtered.map(
                      (s) => _SurahTile(
                        item: s,
                        onTap: () => _openSurah(s, startAyah: 1),
                      ),
                    ),

                    if (_filtered.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: _EmptyState(
                          title: 'لا توجد نتائج',
                          subtitle: 'جرّب اسم السورة أو رقمها',
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// =======================
/// Widgets (same file)
/// =======================

class _TabAppBar extends StatelessWidget {
  final String title;
  const _TabAppBar({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      color: Colors.blue.shade800,
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const Spacer(),
          Icon(Icons.menu_book_rounded, color: Colors.white.withOpacity(.9)),
        ],
      ),
    );
  }
}

class _QuranHeroCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuranHeroCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blue.shade800,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(.9),
                      height: 1.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'ابحث باسم السورة أو رقمها...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: controller.text.trim().isEmpty
            ? null
            : IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded),
              ),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.black.withOpacity(.06)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.black.withOpacity(.06)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.blue.shade800, width: 1.2),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget trailing;

  const _SectionTitle({
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(color: Colors.black.withOpacity(.6)),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }
}

class _SurahTile extends StatelessWidget {
  final _SurahItem item;
  final VoidCallback onTap;

  const _SurahTile({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(.06)),
        ),
        child: Row(
          children: [
            _SurahNumberBadge(number: item.number),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.nameAr,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item.nameEn} • ${item.ayahCount} آية',
                    style: TextStyle(color: Colors.black.withOpacity(.6)),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class _SurahNumberBadge extends StatelessWidget {
  final int number;
  const _SurahNumberBadge({required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.blue.shade800.withOpacity(.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Text(
        '$number',
        style: TextStyle(
          color: Colors.blue.shade800,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;

  const _EmptyState({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off_rounded, size: 34),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(subtitle, style: TextStyle(color: Colors.black.withOpacity(.6))),
        ],
      ),
    );
  }
}



class _SurahItem {
  final int number;
  final String nameAr;
  final String nameEn;
  final int ayahCount;

  const _SurahItem({
    required this.number,
    required this.nameAr,
    required this.nameEn,
    required this.ayahCount,
  });
}
