// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/match_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore;

  FirestoreService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> saveMatch(MatchModel match) async {
    try {
      await _firestore.collection('matches').add({
        ...match.toJson(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error saving match: $e');
    }
  }

  Stream<List<MatchModel>> getMatchesStream() {
    try {
      return _firestore
          .collection('matches')
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        try {
          return snapshot.docs.map((doc) {
            try {
              return MatchModel.fromFirestore(doc);
            } catch (e) {
              print('Error parsing match document ${doc.id}: $e');
              return null;
            }
          }).whereType<MatchModel>().toList();
        } catch (e) {
          print('Error mapping match snapshots: $e');
          return <MatchModel>[];
        }
      }).handleError((e) {
        print('Error streaming matches: $e');
      });
    } catch (e) {
      print('Error creating matches stream: $e');
      return const Stream<List<MatchModel>>.empty();
    }
  }
}
