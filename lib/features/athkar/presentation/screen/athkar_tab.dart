import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../bloc/athkar_bloc.dart';
import '../bloc/athkar_event.dart';
import '../bloc/athkar_state.dart';

class AthkarScreen extends StatefulWidget {
  const AthkarScreen({super.key});

  @override
  State<AthkarScreen> createState() => _AthkarScreenState();
}

class _AthkarScreenState extends State<AthkarScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AthkarBloc>().add(AthkarStarted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<AthkarBloc, AthkarState>(
          buildWhen: (p, c) => p.selectedCategoryTitle != c.selectedCategoryTitle,
          builder: (_, st) =>
              Text(st.selectedCategoryTitle.isEmpty ? 'الأذكار' : st.selectedCategoryTitle),
        ),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: () => context.read<AthkarBloc>().add(AthkarStarted()),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: BlocBuilder<AthkarBloc, AthkarState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null && state.categories.isEmpty) {
            return _ErrorState(
              message: state.error!,
              onRetry: () => context.read<AthkarBloc>().add(AthkarStarted()),
            );
          }

          return Column(
            children: [
              if (state.categories.isNotEmpty)
                _CategoriesBar(
                  categories: state.categories,
                  selectedId: state.selectedCategoryId,
                  onSelect: (id, title) {
                    context.read<AthkarBloc>().add(
                          AthkarSelectCategory(categoryId: id, title: title),
                        );
                  },
                ),
              Expanded(
                child: state.itemsLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _AthkarItemsList(
                        categoryId: state.selectedCategoryId,
                        categoryTitle: state.selectedCategoryTitle,
                        items: state.items,
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// =======================
/// Categories Bar
/// =======================

class _CategoriesBar extends StatelessWidget {
  final List<Map<String, dynamic>> categories;
  final String selectedId;
  final void Function(String id, String title) onSelect;

  const _CategoriesBar({
    required this.categories,
    required this.selectedId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final c = categories[i];
          final id = (c['id'] ?? '') as String;
          final title = (c['title'] ?? 'الأذكار') as String;

          final selected = id.isNotEmpty && id == selectedId;

          return ChoiceChip(
            selected: selected,
            label: Text(title),
            onSelected: (_) => onSelect(id, title),
          );
        },
      ),
    );
  }
}

/// =======================
/// Items List + Progress + Counters + Auto-Scroll
/// =======================

class _AthkarItemsList extends StatefulWidget {
  final String categoryId;
  final String categoryTitle;
  final List<Map<String, dynamic>> items;

  const _AthkarItemsList({
    required this.categoryId,
    required this.categoryTitle,
    required this.items,
  });

  @override
  State<_AthkarItemsList> createState() => _AthkarItemsListState();
}

class _AthkarItemsListState extends State<_AthkarItemsList> {
  bool _ready = false;

  final Map<String, int> _remaining = {}; // id -> remaining
  final ScrollController _scroll = ScrollController();
  final Map<String, GlobalKey> _keys = {}; // id -> key

  String _prefKey(String itemId) => 'athkar_${widget.categoryId}_$itemId';

  @override
  void initState() {
    super.initState();
    _initCounters();
  }

  @override
  void didUpdateWidget(covariant _AthkarItemsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categoryId != widget.categoryId || oldWidget.items != widget.items) {
      _initCounters();
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _initCounters() async {
    setState(() => _ready = false);

    final prefs = await SharedPreferences.getInstance();
    _remaining.clear();

    for (final item in widget.items) {
      final id = _itemId(item);
      if (id.isEmpty) continue;

      final repeat = _itemRepeat(item);
      final saved = prefs.getInt(_prefKey(id));
      _remaining[id] = saved ?? repeat;
    }

    _keys.clear();
    for (final item in widget.items) {
      final id = _itemId(item);
      if (id.isEmpty) continue;
      _keys[id] = GlobalKey();
    }

    if (!mounted) return;
    setState(() => _ready = true);
  }

  String _itemId(Map<String, dynamic> item) {
    return (item['id'] ?? item['docId'] ?? item['key'] ?? '') as String;
  }

  String _itemText(Map<String, dynamic> item) {
    return (item['text'] ?? item['content'] ?? item['zekr'] ?? '') as String;
  }

  String _itemReference(Map<String, dynamic> item) {
    return (item['reference'] ?? item['ref'] ?? item['source'] ?? '') as String;
  }

  int _itemRepeat(Map<String, dynamic> item) {
    final v = item['repeat'] ?? item['count'] ?? item['times'] ?? 1;
    if (v is int) return v;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 1;
    return 1;
  }

  int get _totalRequired {
    int sum = 0;
    for (final item in widget.items) {
      sum += _itemRepeat(item);
    }
    return sum;
  }

  int get _totalDone {
    int done = 0;
    for (final item in widget.items) {
      final id = _itemId(item);
      if (id.isEmpty) continue;

      final total = _itemRepeat(item);
      final rem = _remaining[id] ?? total;
      done += (total - rem).clamp(0, total);
    }
    return done;
  }

  double get _progress {
    final total = _totalRequired;
    if (total == 0) return 0;
    return _totalDone / total;
  }

  Future<void> _saveRemaining(String id, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefKey(id), value);
  }

  Future<void> _resetCategory() async {
    final prefs = await SharedPreferences.getInstance();
    for (final item in widget.items) {
      final id = _itemId(item);
      if (id.isEmpty) continue;
      final repeat = _itemRepeat(item);

      _remaining[id] = repeat;
      await prefs.setInt(_prefKey(id), repeat);
    }
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _scrollToNext(String currentId) async {
    final ids = widget.items.map(_itemId).where((e) => e.isNotEmpty).toList();
    final idx = ids.indexOf(currentId);
    if (idx == -1) return;

    if (idx >= ids.length - 1) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم الانتهاء من أذكار هذه الفئة ✅')),
      );
      return;
    }

    final nextId = ids[idx + 1];
    final key = _keys[nextId];
    if (key == null) return;

    final ctx = key.currentContext;
    if (ctx == null) return;

    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      alignment: 0.15,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) return const Center(child: CircularProgressIndicator());

    if (widget.items.isEmpty) {
      return const _EmptyState(
        title: 'لا يوجد أذكار هنا',
        subtitle: 'أضف عناصر داخل هذه الفئة في JSON',
      );
    }

    return ListView(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
      children: [
        _ProgressHeader(
          title: widget.categoryTitle.isEmpty ? 'الأذكار' : widget.categoryTitle,
          progress: _progress,
          done: _totalDone,
          total: _totalRequired,
          onReset: _resetCategory,
        ),
        const SizedBox(height: 14),

        ...widget.items.map((item) {
          final id = _itemId(item);
          final text = _itemText(item);
          final reference = _itemReference(item);
          final total = _itemRepeat(item);

          // لو ما في id ما بنقدر نخزن progress
          if (id.isEmpty) {
            return _ZikrCard(
              text: text,
              reference: reference,
              remaining: total,
              total: total,
              onTap: null,
            );
          }

          final rem = _remaining[id] ?? total;
          final itemKey = _keys[id];

          return Container(
            key: itemKey,
            child: _ZikrCard(
              text: text,
              reference: reference,
              remaining: rem,
              total: total,
              onTap: rem == 0
                  ? null
                  : () async {
                      final next = (rem - 1).clamp(0, total);
                      setState(() => _remaining[id] = next);
                      await _saveRemaining(id, next);

                      HapticFeedback.lightImpact();

                      if (next == 0) {
                        await Future.delayed(const Duration(milliseconds: 120));
                        if (!mounted) return;
                        await _scrollToNext(id);
                      }
                    },
            ),
          );
        }),
      ],
    );
  }
}

/// =======================
/// UI Pieces
/// =======================

class _ProgressHeader extends StatelessWidget {
  final String title;
  final double progress;
  final int done;
  final int total;
  final VoidCallback onReset;

  const _ProgressHeader({
    required this.title,
    required this.progress,
    required this.done,
    required this.total,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade800.withOpacity(.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress.clamp(0, 1),
                    minHeight: 10,
                  ),
                ),
                const SizedBox(height: 8),
                Text('$done / $total', style: TextStyle(color: Colors.black.withOpacity(.7))),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            onPressed: onReset,
            icon: const Icon(Icons.restart_alt_rounded),
            tooltip: 'إعادة ضبط',
          ),
        ],
      ),
    );
  }
}

class _ZikrCard extends StatelessWidget {
  final String text;
  final String reference;
  final int remaining;
  final int total;
  final VoidCallback? onTap;

  const _ZikrCard({
    required this.text,
    required this.reference,
    required this.remaining,
    required this.total,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final done = remaining == 0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(.06)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CounterBadge(remaining: remaining, total: total),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.7,
                      fontWeight: FontWeight.w700,
                      color: done ? Colors.black.withOpacity(.45) : Colors.black,
                      decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                  ),
                  if (reference.trim().isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      reference,
                      style: TextStyle(color: Colors.black.withOpacity(.55), fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CounterBadge extends StatelessWidget {
  final int remaining;
  final int total;

  const _CounterBadge({required this.remaining, required this.total});

  @override
  Widget build(BuildContext context) {
    final done = remaining == 0;

    return Container(
      width: 54,
      height: 54,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: done ? Colors.green.withOpacity(.12) : Colors.blue.shade800.withOpacity(.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: done
          ? Icon(Icons.check_rounded, color: Colors.green.shade700)
          : Text(
              '$remaining',
              style: TextStyle(
                color: Colors.blue.shade800,
                fontWeight: FontWeight.w900,
                fontSize: 18,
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
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_rounded, size: 40),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text(subtitle, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 40),
            const SizedBox(height: 10),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}