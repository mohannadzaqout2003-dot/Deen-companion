import 'package:cloud_firestore/cloud_firestore.dart';

class QuranRepo {
  final FirebaseFirestore _db;
  QuranRepo(this._db);

  Future<List<Map<String, dynamic>>> fetchSurahs() async {
    final snap = await _db.collection('quran_surahs').orderBy('number').get();
    return snap.docs.map((d) => d.data()).toList();
  }

  Stream<List<Map<String, dynamic>>> streamAyahs(int surahNumber) {
    return _db
        .collection('quran_surahs')
        .doc('$surahNumber')
        .collection('ayahs')
        .orderBy('number')
        .snapshots()
        .map((s) => s.docs.map((d) => d.data()).toList());
  }

  Stream<Map<String, dynamic>?> streamLastRead(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('progress')
        .doc('quran')
        .snapshots()
        .map((d) => d.data());
  }

  Future<void> saveLastRead({
    required String uid,
    required int surahNumber,
    required int ayahNumber,
  }) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('progress')
        .doc('quran')
        .set({
      'lastSurah': surahNumber,
      'lastAyah': ayahNumber,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
