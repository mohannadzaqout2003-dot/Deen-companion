import 'package:equatable/equatable.dart';

class TrackerState extends Equatable {
  final bool loading;

  final int quranPages;
  final int athkarCount;
  final double sadaqa;

  final int quranTarget;
  final int athkarTarget;
  final double sadaqaTarget;

  final String dateKey;

  const TrackerState({
    this.loading = false,
    this.quranPages = 0,
    this.athkarCount = 0,
    this.sadaqa = 0.0,
    this.quranTarget = 4,
    this.athkarTarget = 33,
    this.sadaqaTarget = 10.0,
    required this.dateKey,
  });

  TrackerState copyWith({
    bool? loading,
    int? quranPages,
    int? athkarCount,
    double? sadaqa,
    int? quranTarget,
    int? athkarTarget,
    double? sadaqaTarget,
    String? dateKey,
  }) {
    return TrackerState(
      loading: loading ?? this.loading,
      quranPages: quranPages ?? this.quranPages,
      athkarCount: athkarCount ?? this.athkarCount,
      sadaqa: sadaqa ?? this.sadaqa,
      quranTarget: quranTarget ?? this.quranTarget,
      athkarTarget: athkarTarget ?? this.athkarTarget,
      sadaqaTarget: sadaqaTarget ?? this.sadaqaTarget,
      dateKey: dateKey ?? this.dateKey,
    );
  }

  double get quranProgress => quranTarget <= 0 ? 0 : (quranPages / quranTarget).clamp(0.0, 1.0);
  double get athkarProgress => athkarTarget <= 0 ? 0 : (athkarCount / athkarTarget).clamp(0.0, 1.0);
  double get sadaqaProgress => sadaqaTarget <= 0 ? 0 : (sadaqa / sadaqaTarget).clamp(0.0, 1.0);
  double get overall => ((quranProgress + athkarProgress + sadaqaProgress) / 3).clamp(0.0, 1.0);

  @override
  List<Object?> get props => [
        loading,
        quranPages,
        athkarCount,
        sadaqa,
        quranTarget,
        athkarTarget,
        sadaqaTarget,
        dateKey,
      ];
}
