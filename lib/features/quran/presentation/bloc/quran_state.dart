import 'package:equatable/equatable.dart';

class QuranState extends Equatable {
  final bool loading;
  final List<Map<String, dynamic>> surahs;

  final int lastSurah;
  final int lastAyah;

  const QuranState({
    this.loading = false,
    this.surahs = const [],
    this.lastSurah = 1,
    this.lastAyah = 1,
  });

  QuranState copyWith({
    bool? loading,
    List<Map<String, dynamic>>? surahs,
    int? lastSurah,
    int? lastAyah,
  }) {
    return QuranState(
      loading: loading ?? this.loading,
      surahs: surahs ?? this.surahs,
      lastSurah: lastSurah ?? this.lastSurah,
      lastAyah: lastAyah ?? this.lastAyah,
    );
  }

  @override
  List<Object?> get props => [loading, surahs, lastSurah, lastAyah];
}
