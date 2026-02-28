import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ramadan_app/features/quran/data/quran_api.dart';
import 'package:ramadan_app/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:ramadan_app/features/quran/presentation/bloc/quran_event.dart';
import 'package:ramadan_app/features/quran/presentation/bloc/quran_state.dart';
import 'package:ramadan_app/features/quran/presentation/screen/surah_page.dart';

class SurahReaderScreen extends StatefulWidget {
  const SurahReaderScreen({super.key});

  @override
  State<SurahReaderScreen> createState() => _SurahReaderScreenState();
}

class _SurahReaderScreenState extends State<SurahReaderScreen> {
  late final PageController _pageController;
  late final QuranPagesApi _api;

  final Map<int, Future<List<PageAyah>>> _pageCache = {};

  bool _locating = true;
  int _currentPage = 1;

  final bool _enablePageTurnEffect = true;

  @override
  void initState() {
    super.initState();
    _api = QuranPagesApi();
    _pageController = PageController();
  }

  Future<List<PageAyah>> _loadPage(int pageNumber) {
    return _pageCache.putIfAbsent(pageNumber, () => _api.fetchPage(pageNumber));
  }

  Future<int?> _findPageForAyah({
    required int surahNumber,
    required int startPage,
    required int endPage,
    required int targetAyah,
  }) async {
    final minPage = startPage < endPage ? startPage : endPage;
    final maxPage = startPage < endPage ? endPage : startPage;

    for (int p = minPage; p <= maxPage; p++) {
      final ayahs = await _loadPage(p);
      final found = ayahs.any(
        (a) => a.surahNumber == surahNumber && a.numberInSurah == targetAyah,
      );
      if (found) return p;
    }
    return null;
  }

  bool _didAutoJump = false;

  Future<void> _autoJumpToLastRead({
    required int surahNumber,
    required int startPage,
    required int endPage,
    required int? startAyahFromArgs,
    required QuranState qState,
  }) async {
    if (_didAutoJump) return;
    _didAutoJump = true;

    int? targetAyah = startAyahFromArgs;

    if (targetAyah == null && qState.lastSurah == surahNumber) {
      targetAyah = qState.lastAyah;
    }

    final minPage = startPage < endPage ? startPage : endPage;
    final maxPage = startPage < endPage ? endPage : startPage;

    if (targetAyah == null) {
      setState(() {
        _currentPage = minPage;
        _locating = false;
      });
      return;
    }

    final page = await _findPageForAyah(
      surahNumber: surahNumber,
      startPage: startPage,
      endPage: endPage,
      targetAyah: targetAyah,
    );

    final targetPage = (page ?? minPage).clamp(minPage, maxPage);

    final pageCount = (maxPage - minPage) + 1;

    final targetIndex = (targetPage - minPage).clamp(0, pageCount - 1);

    if (!mounted) return;

    _pageController.jumpToPage(targetIndex);

    setState(() {
      _currentPage = targetPage;
      _locating = false;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final surahNumber = (args['number'] ?? 1) as int;
    final nameAr = (args['nameAr'] ?? 'سورة') as String;
    final nameEn = (args['nameEn'] ?? '') as String;

    final startAyahFromArgs = args['startAyah'] as int?;

    final startPage = SurahPages.start(surahNumber);
    final endPage = SurahPages.end(surahNumber);
    final totalPages = (endPage - startPage + 1).clamp(1, 604);

    final quranBloc = context.read<QuranBloc>();

    return Scaffold(
      appBar: AppBar(
        title: Text(nameAr),
        actions: [
          if (nameEn.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Text(nameEn, style: const TextStyle(fontSize: 12)),
              ),
            ),
        ],
      ),
      body: BlocBuilder<QuranBloc, QuranState>(
        builder: (context, qState) {
          _autoJumpToLastRead(
            surahNumber: surahNumber,
            startPage: startPage,
            endPage: endPage,
            startAyahFromArgs: startAyahFromArgs,
            qState: qState,
          );

          return Stack(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                    child: Row(
                      children: [
                        Text('صفحة $_currentPage'),
                        const Spacer(),
                        Text('($startPage - $endPage)'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: endPage - startPage + 1,
                      onPageChanged: (i) {
                        setState(() => _currentPage = startPage + i);
                      },
                      itemBuilder: (context, i) {
                        final pageNumber = startPage + i;

                        final pageWidget = FutureBuilder<List<PageAyah>>(
                          future: _loadPage(pageNumber),
                          builder: (context, snap) {
                            if (snap.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            if (snap.hasError) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(
                                    'تعذر تحميل الصفحة $pageNumber\n${snap.error}',
                                  ),
                                ),
                              );
                            }

                            final ayahs = (snap.data ?? [])
                                .where((a) => a.surahNumber == surahNumber)
                                .toList();

                            return _MushafPage(
                              ayahs: ayahs,
                              onAyahTap: (ayahNumber) {
                                quranBloc.add(
                                  QuranSaveLastRead(
                                    surahNumber: surahNumber,
                                    ayahNumber: ayahNumber,
                                  ),
                                );

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'تم حفظ آخر قراءة: $nameAr - آية $ayahNumber',
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );

                        if (!_enablePageTurnEffect) return pageWidget;

                        return AnimatedBuilder(
                          animation: _pageController,
                          builder: (context, child) {
                            double value = 0;
                            if (_pageController.hasClients &&
                                _pageController.position.haveDimensions) {
                              final page =
                                  _pageController.page ??
                                  _pageController.initialPage.toDouble();
                              value = (page - i).clamp(-1.0, 1.0);
                            }

                            final angle = value * 0.6;
                            final transform = Matrix4.identity()
                              ..setEntry(3, 2, 0.0012)
                              ..rotateY(angle);

                            return Transform(
                              alignment: value > 0
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              transform: transform,
                              child: child,
                            );
                          },
                          child: pageWidget,
                        );
                      },
                    ),
                  ),
                ],
              ),

              if (_locating)
                Container(
                  color: Colors.black.withOpacity(.08),
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 10),
                        Text('جارٍ فتح الصفحة المناسبة...'),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MushafPage extends StatelessWidget {
  final List<PageAyah> ayahs;
  final void Function(int ayahNumber) onAyahTap;

  const _MushafPage({required this.ayahs, required this.onAyahTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          child: Text.rich(
            TextSpan(
              children: [
                for (final a in ayahs) ...[
                  TextSpan(
                    text: '${a.text.trim()} ',
                    style: const TextStyle(
                      fontSize: 22,
                      height: 2.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: GestureDetector(
                      onTap: () => onAyahTap(a.numberInSurah),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.withOpacity(.08),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: Colors.black.withOpacity(.08),
                          ),
                        ),
                        child: Text(
                          '${a.numberInSurah}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            textAlign: TextAlign.justify,
          ),
        ),
      ),
    );
  }
}
