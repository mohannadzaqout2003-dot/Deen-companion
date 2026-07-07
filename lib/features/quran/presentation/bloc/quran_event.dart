import 'package:equatable/equatable.dart';

sealed class QuranEvent extends Equatable {
  const QuranEvent();
  @override
  List<Object?> get props => [];
}

class QuranStarted extends QuranEvent {}

class QuranSaveLastRead extends QuranEvent {
  final int surahNumber;
  final int ayahNumber;
  const QuranSaveLastRead({required this.surahNumber, required this.ayahNumber});
  @override
  List<Object?> get props => [surahNumber, ayahNumber];
}

class QuranLastReadUpdated extends QuranEvent {
  final int lastSurah;
  final int lastAyah;
  const QuranLastReadUpdated({required this.lastSurah, required this.lastAyah});
  @override
  List<Object?> get props => [lastSurah, lastAyah];
}
