import 'package:equatable/equatable.dart';

sealed class TrackerEvent extends Equatable {
  const TrackerEvent();
  @override
  List<Object?> get props => [];
}

class TrackerStarted extends TrackerEvent {}

class TrackerSettingsUpdated extends TrackerEvent {
  final int quranTarget;
  final int athkarTarget;
  final double sadaqaTarget;
  const TrackerSettingsUpdated({
    required this.quranTarget,
    required this.athkarTarget,
    required this.sadaqaTarget,
  });

  @override
  List<Object?> get props => [quranTarget, athkarTarget, sadaqaTarget];
}

class TrackerDayUpdated extends TrackerEvent {
  final int quranPages;
  final int athkarCount;
  final double sadaqa;
  const TrackerDayUpdated({
    required this.quranPages,
    required this.athkarCount,
    required this.sadaqa,
  });

  @override
  List<Object?> get props => [quranPages, athkarCount, sadaqa];
}

class TrackerIncQuran extends TrackerEvent {}
class TrackerDecQuran extends TrackerEvent {}

class TrackerIncAthkar extends TrackerEvent {}
class TrackerDecAthkar extends TrackerEvent {}

class TrackerIncSadaqa extends TrackerEvent {}
class TrackerDecSadaqa extends TrackerEvent {}

class TrackerSaveTargets extends TrackerEvent {
  final int quranTarget;
  final int athkarTarget;
  final double sadaqaTarget;
  const TrackerSaveTargets({
    required this.quranTarget,
    required this.athkarTarget,
    required this.sadaqaTarget,
  });

  @override
  List<Object?> get props => [quranTarget, athkarTarget, sadaqaTarget];
}

class TrackerResetToday extends TrackerEvent {}
