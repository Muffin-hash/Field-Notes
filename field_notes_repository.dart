import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/field_note.dart';

class FieldNotesRepository {
  FieldNotesRepository({FirebaseFirestore? firestore}) : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static final List<FieldNote> demoNotes = [
    FieldNote(
      id: 'demo-1',
      title: 'Riverside habitat survey',
      location: 'North Creek · 40.7128, -74.0060',
      category: 'Environment',
      summary: 'Water quality and plant coverage observations collected during the morning route.',
      createdAt: DateTime(2026, 8, 18, 9, 20),
      isSynced: true,
    ),
    FieldNote(
      id: 'demo-2',
      title: 'Streetlight maintenance check',
      location: 'Oak Avenue · Sector 04',
      category: 'Infrastructure',
      summary: 'Two fixtures require replacement; remaining lights passed the evening inspection.',
      createdAt: DateTime(2026, 8, 17, 16, 45),
      isSynced: true,
    ),
    FieldNote(
      id: 'demo-3',
      title: 'Community garden inventory',
      location: 'Maple Community Hub',
      category: 'Community',
      summary: 'Updated the seasonal inventory and attached three reference photographs.',
      createdAt: DateTime(2026, 8, 16, 11, 10),
      isSynced: true,
    ),
  ];

  Stream<List<FieldNote>> watchNotes() async* {
    try {
      await for (final snapshot in _firestore
          .collection('field_notes')
          .orderBy('createdAt', descending: true)
          .snapshots(includeMetadataChanges: true)) {
        if (snapshot.docs.isEmpty) {
          yield demoNotes;
        } else {
          yield snapshot.docs.map((doc) => FieldNote.fromMap(doc.id, doc.data())).toList();
        }
      }
    } catch (_) {
      yield demoNotes;
    }
  }

  Future<void> addNote(FieldNote note) async {
    try {
      await _firestore.collection('field_notes').doc(note.id).set(note.toMap());
    } catch (_) {
      // Firestore persistence queues the write when configured. In demo mode the
      // provider keeps the optimistic item visible and reports the sync state.
    }
  }
}
