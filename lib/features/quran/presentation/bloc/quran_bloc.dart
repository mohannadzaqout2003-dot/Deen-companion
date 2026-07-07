import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ramadan_app/features/quran/data/quran_repo.dart';
import 'quran_event.dart';
import 'quran_state.dart';

class QuranBloc extends Bloc<QuranEvent, QuranState> {
  final QuranRepo repo;
  final String uid;

  StreamSubscription? _lastReadSub;

  QuranBloc({required this.repo, required this.uid}) : super(const QuranState()) {
    on<QuranStarted>(_onStarted);
    on<QuranSaveLastRead>(_onSaveLastRead);
    on<QuranLastReadUpdated>(_onLastReadUpdated);
  }

  Future<void> _onStarted(QuranStarted event, Emitter<QuranState> emit) async {
    emit(state.copyWith(loading: true));

    final surahs = await repo.fetchSurahs();

    _lastReadSub?.cancel();
    _lastReadSub = repo.streamLastRead(uid).listen((data) {
      final lastSurah = (data?['lastSurah'] ?? 1) as int;
      final lastAyah = (data?['lastAyah'] ?? 1) as int;
      add(QuranLastReadUpdated(lastSurah: lastSurah, lastAyah: lastAyah));
    });

    emit(state.copyWith(loading: false, surahs: surahs));
  }

  Future<void> _onSaveLastRead(QuranSaveLastRead event, Emitter<QuranState> emit) async {
    await repo.saveLastRead(
      uid: uid,
      surahNumber: event.surahNumber,
      ayahNumber: event.ayahNumber,
    );
  }

  void _onLastReadUpdated(QuranLastReadUpdated event, Emitter<QuranState> emit) {
    emit(state.copyWith(lastSurah: event.lastSurah, lastAyah: event.lastAyah));
  }

  @override
  Future<void> close() {
    _lastReadSub?.cancel();
    return super.close();
  }
}
