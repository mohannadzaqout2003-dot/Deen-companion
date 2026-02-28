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
    _SurahItem(
      number: 21,
      nameAr: 'الأنبياء',
      nameEn: 'Al-Anbiya',
      ayahCount: 112,
    ),
    _SurahItem(number: 22, nameAr: 'الحج', nameEn: 'Al-Hajj', ayahCount: 78),
    _SurahItem(
      number: 23,
      nameAr: 'المؤمنون',
      nameEn: 'Al-Mu’minun',
      ayahCount: 118,
    ),
    _SurahItem(number: 24, nameAr: 'النور', nameEn: 'An-Nur', ayahCount: 64),
    _SurahItem(
      number: 25,
      nameAr: 'الفرقان',
      nameEn: 'Al-Furqan',
      ayahCount: 77,
    ),
    _SurahItem(
      number: 26,
      nameAr: 'الشعراء',
      nameEn: 'Ash-Shu’ara',
      ayahCount: 227,
    ),
    _SurahItem(number: 27, nameAr: 'النمل', nameEn: 'An-Naml', ayahCount: 93),
    _SurahItem(number: 28, nameAr: 'القصص', nameEn: 'Al-Qasas', ayahCount: 88),
    _SurahItem(
      number: 29,
      nameAr: 'العنكبوت',
      nameEn: 'Al-Ankabut',
      ayahCount: 69,
    ),
    _SurahItem(number: 30, nameAr: 'الروم', nameEn: 'Ar-Rum', ayahCount: 60),
    _SurahItem(number: 31, nameAr: 'لقمان', nameEn: 'Luqman', ayahCount: 34),
    _SurahItem(
      number: 32,
      nameAr: 'السجدة',
      nameEn: 'As-Sajdah',
      ayahCount: 30,
    ),
    _SurahItem(
      number: 33,
      nameAr: 'الأحزاب',
      nameEn: 'Al-Ahzab',
      ayahCount: 73,
    ),
    _SurahItem(number: 34, nameAr: 'سبأ', nameEn: 'Saba', ayahCount: 54),
    _SurahItem(number: 35, nameAr: 'فاطر', nameEn: 'Fatir', ayahCount: 45),
    _SurahItem(number: 36, nameAr: 'يس', nameEn: 'Ya-Sin', ayahCount: 83),
    _SurahItem(
      number: 37,
      nameAr: 'الصافات',
      nameEn: 'As-Saffat',
      ayahCount: 182,
    ),
    _SurahItem(number: 38, nameAr: 'ص', nameEn: 'Sad', ayahCount: 88),
    _SurahItem(number: 39, nameAr: 'الزمر', nameEn: 'Az-Zumar', ayahCount: 75),
    _SurahItem(number: 40, nameAr: 'غافر', nameEn: 'Ghafir', ayahCount: 85),
    _SurahItem(number: 41, nameAr: 'فصلت', nameEn: 'Fussilat', ayahCount: 54),
    _SurahItem(
      number: 42,
      nameAr: 'الشورى',
      nameEn: 'Ash-Shura',
      ayahCount: 53,
    ),
    _SurahItem(
      number: 43,
      nameAr: 'الزخرف',
      nameEn: 'Az-Zukhruf',
      ayahCount: 89,
    ),
    _SurahItem(
      number: 44,
      nameAr: 'الدخان',
      nameEn: 'Ad-Dukhan',
      ayahCount: 59,
    ),
    _SurahItem(
      number: 45,
      nameAr: 'الجاثية',
      nameEn: 'Al-Jathiyah',
      ayahCount: 37,
    ),
    _SurahItem(
      number: 46,
      nameAr: 'الأحقاف',
      nameEn: 'Al-Ahqaf',
      ayahCount: 35,
    ),
    _SurahItem(number: 47, nameAr: 'محمد', nameEn: 'Muhammad', ayahCount: 38),
    _SurahItem(number: 48, nameAr: 'الفتح', nameEn: 'Al-Fath', ayahCount: 29),
    _SurahItem(
      number: 49,
      nameAr: 'الحجرات',
      nameEn: 'Al-Hujurat',
      ayahCount: 18,
    ),
    _SurahItem(number: 50, nameAr: 'ق', nameEn: 'Qaf', ayahCount: 45),
    _SurahItem(
      number: 51,
      nameAr: 'الذاريات',
      nameEn: 'Adh-Dhariyat',
      ayahCount: 60,
    ),
    _SurahItem(number: 52, nameAr: 'الطور', nameEn: 'At-Tur', ayahCount: 49),
    _SurahItem(number: 53, nameAr: 'النجم', nameEn: 'An-Najm', ayahCount: 62),
    _SurahItem(number: 54, nameAr: 'القمر', nameEn: 'Al-Qamar', ayahCount: 55),
    _SurahItem(
      number: 55,
      nameAr: 'الرحمن',
      nameEn: 'Ar-Rahman',
      ayahCount: 78,
    ),
    _SurahItem(
      number: 56,
      nameAr: 'الواقعة',
      nameEn: 'Al-Waqi’ah',
      ayahCount: 96,
    ),
    _SurahItem(number: 57, nameAr: 'الحديد', nameEn: 'Al-Hadid', ayahCount: 29),
    _SurahItem(
      number: 58,
      nameAr: 'المجادلة',
      nameEn: 'Al-Mujadila',
      ayahCount: 22,
    ),
    _SurahItem(number: 59, nameAr: 'الحشر', nameEn: 'Al-Hashr', ayahCount: 24),
    _SurahItem(
      number: 60,
      nameAr: 'الممتحنة',
      nameEn: 'Al-Mumtahanah',
      ayahCount: 13,
    ),
    _SurahItem(number: 61, nameAr: 'الصف', nameEn: 'As-Saff', ayahCount: 14),
    _SurahItem(
      number: 62,
      nameAr: 'الجمعة',
      nameEn: 'Al-Jumu’ah',
      ayahCount: 11,
    ),
    _SurahItem(
      number: 63,
      nameAr: 'المنافقون',
      nameEn: 'Al-Munafiqun',
      ayahCount: 11,
    ),
    _SurahItem(
      number: 64,
      nameAr: 'التغابن',
      nameEn: 'At-Taghabun',
      ayahCount: 18,
    ),
    _SurahItem(number: 65, nameAr: 'الطلاق', nameEn: 'At-Talaq', ayahCount: 12),
    _SurahItem(
      number: 66,
      nameAr: 'التحريم',
      nameEn: 'At-Tahrim',
      ayahCount: 12,
    ),
    _SurahItem(number: 67, nameAr: 'الملك', nameEn: 'Al-Mulk', ayahCount: 30),
    _SurahItem(number: 68, nameAr: 'القلم', nameEn: 'Al-Qalam', ayahCount: 52),
    _SurahItem(
      number: 69,
      nameAr: 'الحاقة',
      nameEn: 'Al-Haqqah',
      ayahCount: 52,
    ),
    _SurahItem(
      number: 70,
      nameAr: 'المعارج',
      nameEn: 'Al-Ma’arij',
      ayahCount: 44,
    ),
    _SurahItem(number: 71, nameAr: 'نوح', nameEn: 'Nuh', ayahCount: 28),
    _SurahItem(number: 72, nameAr: 'الجن', nameEn: 'Al-Jinn', ayahCount: 28),
    _SurahItem(
      number: 73,
      nameAr: 'المزمل',
      nameEn: 'Al-Muzzammil',
      ayahCount: 20,
    ),
    _SurahItem(
      number: 74,
      nameAr: 'المدثر',
      nameEn: 'Al-Muddathir',
      ayahCount: 56,
    ),
    _SurahItem(
      number: 75,
      nameAr: 'القيامة',
      nameEn: 'Al-Qiyamah',
      ayahCount: 40,
    ),
    _SurahItem(
      number: 76,
      nameAr: 'الإنسان',
      nameEn: 'Al-Insan',
      ayahCount: 31,
    ),
    _SurahItem(
      number: 77,
      nameAr: 'المرسلات',
      nameEn: 'Al-Mursalat',
      ayahCount: 50,
    ),
    _SurahItem(number: 78, nameAr: 'النبأ', nameEn: 'An-Naba', ayahCount: 40),
    _SurahItem(
      number: 79,
      nameAr: 'النازعات',
      nameEn: 'An-Nazi’at',
      ayahCount: 46,
    ),
    _SurahItem(number: 80, nameAr: 'عبس', nameEn: 'Abasa', ayahCount: 42),
    _SurahItem(
      number: 81,
      nameAr: 'التكوير',
      nameEn: 'At-Takwir',
      ayahCount: 29,
    ),
    _SurahItem(
      number: 82,
      nameAr: 'الإنفطار',
      nameEn: 'Al-Infitar',
      ayahCount: 19,
    ),
    _SurahItem(
      number: 83,
      nameAr: 'المطففين',
      nameEn: 'Al-Mutaffifin',
      ayahCount: 36,
    ),
    _SurahItem(
      number: 84,
      nameAr: 'الإنشقاق',
      nameEn: 'Al-Inshiqaq',
      ayahCount: 25,
    ),
    _SurahItem(number: 85, nameAr: 'البروج', nameEn: 'Al-Buruj', ayahCount: 22),
    _SurahItem(number: 86, nameAr: 'الطارق', nameEn: 'At-Tariq', ayahCount: 17),
    _SurahItem(number: 87, nameAr: 'الأعلى', nameEn: 'Al-A’la', ayahCount: 19),
    _SurahItem(
      number: 88,
      nameAr: 'الغاشية',
      nameEn: 'Al-Ghashiyah',
      ayahCount: 26,
    ),
    _SurahItem(number: 89, nameAr: 'الفجر', nameEn: 'Al-Fajr', ayahCount: 30),
    _SurahItem(number: 90, nameAr: 'البلد', nameEn: 'Al-Balad', ayahCount: 20),
    _SurahItem(number: 91, nameAr: 'الشمس', nameEn: 'Ash-Shams', ayahCount: 15),
    _SurahItem(number: 92, nameAr: 'الليل', nameEn: 'Al-Layl', ayahCount: 21),
    _SurahItem(number: 93, nameAr: 'الضحى', nameEn: 'Ad-Duhaa', ayahCount: 11),
    _SurahItem(number: 94, nameAr: 'الشرح', nameEn: 'Ash-Sharh', ayahCount: 8),
    _SurahItem(number: 95, nameAr: 'التين', nameEn: 'At-Tin', ayahCount: 8),
    _SurahItem(number: 96, nameAr: 'العلق', nameEn: 'Al-‘Alaq', ayahCount: 19),
    _SurahItem(number: 97, nameAr: 'القدر', nameEn: 'Al-Qadr', ayahCount: 5),
    _SurahItem(
      number: 98,
      nameAr: 'البينة',
      nameEn: 'Al-Bayyinah',
      ayahCount: 8,
    ),
    _SurahItem(
      number: 99,
      nameAr: 'الزلزلة',
      nameEn: 'Az-Zalzalah',
      ayahCount: 8,
    ),
    _SurahItem(
      number: 100,
      nameAr: 'العاديات',
      nameEn: 'Al-‘Adiyat',
      ayahCount: 11,
    ),
    _SurahItem(
      number: 101,
      nameAr: 'القارعة',
      nameEn: 'Al-Qari’ah',
      ayahCount: 11,
    ),
    _SurahItem(
      number: 102,
      nameAr: 'التكاثر',
      nameEn: 'At-Takathur',
      ayahCount: 8,
    ),
    _SurahItem(number: 103, nameAr: 'العصر', nameEn: 'Al-‘Asr', ayahCount: 3),
    _SurahItem(
      number: 104,
      nameAr: 'الهمزة',
      nameEn: 'Al-Humazah',
      ayahCount: 9,
    ),
    _SurahItem(number: 105, nameAr: 'الفيل', nameEn: 'Al-Fil', ayahCount: 5),
    _SurahItem(number: 106, nameAr: 'قريش', nameEn: 'Quraysh', ayahCount: 4),
    _SurahItem(
      number: 107,
      nameAr: 'الماعون',
      nameEn: 'Al-Ma’un',
      ayahCount: 7,
    ),
    _SurahItem(
      number: 108,
      nameAr: 'الكوثر',
      nameEn: 'Al-Kawthar',
      ayahCount: 3,
    ),
    _SurahItem(
      number: 109,
      nameAr: 'الكافرون',
      nameEn: 'Al-Kafirun',
      ayahCount: 6,
    ),
    _SurahItem(number: 110, nameAr: 'النصر', nameEn: 'An-Nasr', ayahCount: 3),
    _SurahItem(number: 111, nameAr: 'المسد', nameEn: 'Al-Masad', ayahCount: 5),
    _SurahItem(
      number: 112,
      nameAr: 'الإخلاص',
      nameEn: 'Al-Ikhlas',
      ayahCount: 4,
    ),
    _SurahItem(number: 113, nameAr: 'الفلق', nameEn: 'Al-Falaq', ayahCount: 5),
    _SurahItem(number: 114, nameAr: 'الناس', nameEn: 'An-Nas', ayahCount: 6),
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
