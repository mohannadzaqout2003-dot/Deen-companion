import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ramadan_app/features/tracker/data/tracker_repo.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_event.dart';
import 'tracker_state.dart';

class TrackerBloc extends Bloc<TrackerEvent, TrackerState> {
  final TrackerRepo repo;
  final String uid;

  StreamSubscription? _settingsSub;
  StreamSubscription? _daySub;

  TrackerBloc({required this.repo, required this.uid, required String dateKey})
    : super(TrackerState(dateKey: dateKey)) {
    on<TrackerStarted>(_onStarted);

    on<TrackerSettingsUpdated>(_onSettingsUpdated);
    on<TrackerDayUpdated>(_onDayUpdated);

    on<TrackerIncQuran>(_incQuran);
    on<TrackerDecQuran>(_decQuran);

    on<TrackerIncAthkar>(_incAthkar);
    on<TrackerDecAthkar>(_decAthkar);

    on<TrackerIncSadaqa>(_incSadaqa);
    on<TrackerDecSadaqa>(_decSadaqa);

    on<TrackerSaveTargets>(_saveTargets);
    on<TrackerResetToday>(_resetToday);
  }

  Future<void> _onStarted(
    TrackerStarted event,
    Emitter<TrackerState> emit,
  ) async {
    emit(state.copyWith(loading: true));

    _settingsSub?.cancel();
    _settingsSub = repo.streamSettings(uid).listen((data) {
      final qt = (data?['quranTarget'] ?? 4) as int;
      final at = (data?['athkarTarget'] ?? 33) as int;
      final st = (data?['sadaqaTarget'] ?? 10.0) as num;

      add(
        TrackerSettingsUpdated(
          quranTarget: qt,
          athkarTarget: at,
          sadaqaTarget: st.toDouble(),
        ),
      );
    });

    _daySub?.cancel();
    _daySub = repo.streamDay(uid, state.dateKey).listen((data) {
      final qp = (data?['quranPages'] ?? 0) as int;
      final ac = (data?['athkarCount'] ?? 0) as int;
      final sd = (data?['sadaqa'] ?? 0.0) as num;

      add(
        TrackerDayUpdated(
          quranPages: qp,
          athkarCount: ac,
          sadaqa: sd.toDouble(),
        ),
      );
    });

    emit(state.copyWith(loading: false));
  }

  void _onSettingsUpdated(
    TrackerSettingsUpdated e,
    Emitter<TrackerState> emit,
  ) {
    emit(
      state.copyWith(
        quranTarget: e.quranTarget,
        athkarTarget: e.athkarTarget,
        sadaqaTarget: e.sadaqaTarget,
      ),
    );
  }

  void _onDayUpdated(TrackerDayUpdated e, Emitter<TrackerState> emit) {
    emit(
      state.copyWith(
        quranPages: e.quranPages,
        athkarCount: e.athkarCount,
        sadaqa: e.sadaqa,
      ),
    );
  }

  Future<void> _syncDay(Emitter<TrackerState> emit, TrackerState next) async {
    emit(next);
    await repo.updateDay(
      uid: uid,
      dateKey: next.dateKey,
      quranPages: next.quranPages,
      athkarCount: next.athkarCount,
      sadaqa: next.sadaqa,
    );
  }

  Future<void> _incQuran(TrackerIncQuran e, Emitter<TrackerState> emit) async {
    final next = state.copyWith(quranPages: state.quranPages + 1);
    await _syncDay(emit, next);
  }

  Future<void> _decQuran(TrackerDecQuran e, Emitter<TrackerState> emit) async {
    final next = state.copyWith(
      quranPages: (state.quranPages - 1).clamp(0, 999999),
    );
    await _syncDay(emit, next);
  }

  Future<void> _incAthkar(
    TrackerIncAthkar e,
    Emitter<TrackerState> emit,
  ) async {
    final next = state.copyWith(athkarCount: state.athkarCount + 1);
    await _syncDay(emit, next);
  }

  Future<void> _decAthkar(
    TrackerDecAthkar e,
    Emitter<TrackerState> emit,
  ) async {
    final next = state.copyWith(
      athkarCount: (state.athkarCount - 1).clamp(0, 999999),
    );
    await _syncDay(emit, next);
  }

  Future<void> _incSadaqa(
    TrackerIncSadaqa e,
    Emitter<TrackerState> emit,
  ) async {
    final next = state.copyWith(sadaqa: (state.sadaqa + 1).toDouble());
    await _syncDay(emit, next);
  }

  Future<void> _decSadaqa(
    TrackerDecSadaqa e,
    Emitter<TrackerState> emit,
  ) async {
    final next = state.copyWith(
      sadaqa: (state.sadaqa - 1).clamp(0, 999999).toDouble(),
    );
    await _syncDay(emit, next);
  }

  Future<void> _saveTargets(
    TrackerSaveTargets e,
    Emitter<TrackerState> emit,
  ) async {
    await repo.saveSettings(
      uid: uid,
      quranTarget: e.quranTarget,
      athkarTarget: e.athkarTarget,
      sadaqaTarget: e.sadaqaTarget,
    );
  }

  Future<void> _resetToday(
    TrackerResetToday e,
    Emitter<TrackerState> emit,
  ) async {
    await repo.resetDay(uid: uid, dateKey: state.dateKey);
  }

  @override
  Future<void> close() {
    _settingsSub?.cancel();
    _daySub?.cancel();
    return super.close();
  }
}
