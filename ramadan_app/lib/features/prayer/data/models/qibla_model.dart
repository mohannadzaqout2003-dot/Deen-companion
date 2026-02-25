class QiblaModel {
  final double direction; // degrees

  QiblaModel({required this.direction});

  factory QiblaModel.fromAladhanJson(Map<String, dynamic> json) {
    final d = (json['direction'] ?? 0).toDouble();
    return QiblaModel(direction: d);
  }
}