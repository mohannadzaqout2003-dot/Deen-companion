import 'package:cloud_firestore/cloud_firestore.dart';

class TrackerRepo {
  final FirebaseFirestore _db;
  TrackerRepo(this._db);

  DocumentReference<Map<String, dynamic>> _settingsRef(String uid) =>
      _db.collection('users').doc(uid).collection('settings').doc('tracker');

  DocumentReference<Map<String, dynamic>> _dayRef(String uid, String dateKey) =>
      _db.collection('users').doc(uid).collection('progress').doc('tracker').collection('days').doc(dateKey);

  // ✅ settings (targets)
  Stream<Map<String, dynamic>?> streamSettings(String uid) {
    return _settingsRef(uid).snapshots().map((d) => d.data());
  }

  Future<void> saveSettings({
    required String uid,
    required int quranTarget,
    required int athkarTarget,
    required double sadaqaTarget,
  }) async {
    await _settingsRef(uid).set({
      'quranTarget': quranTarget,
      'athkarTarget': athkarTarget,
      'sadaqaTarget': sadaqaTarget,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ✅ daily progress
  Stream<Map<String, dynamic>?> streamDay(String uid, String dateKey) {
    return _dayRef(uid, dateKey).snapshots().map((d) => d.data());
  }

  Future<void> updateDay({
    required String uid,
    required String dateKey,
    required int quranPages,
    required int athkarCount,
    required double sadaqa,
  }) async {
    await _dayRef(uid, dateKey).set({
      'quranPages': quranPages,
      'athkarCount': athkarCount,
      'sadaqa': sadaqa,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> resetDay({
    required String uid,
    required String dateKey,
  }) async {
    await _dayRef(uid, dateKey).set({
      'quranPages': 0,
      'athkarCount': 0,
      'sadaqa': 0.0,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
