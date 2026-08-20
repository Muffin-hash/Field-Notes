import 'package:cloud_firestore/cloud_firestore.dart';

class FieldNote {
  const FieldNote({
    required this.id,
    required this.title,
    required this.location,
    required this.category,
    required this.summary,
    required this.createdAt,
    required this.isSynced,
  });

  final String id;
  final String title;
  final String location;
  final String category;
  final String summary;
  final DateTime createdAt;
  final bool isSynced;

  factory FieldNote.fromMap(String id, Map<String, dynamic> data) {
    final rawDate = data['createdAt'];
    final date = rawDate is Timestamp ? rawDate.toDate() : DateTime.tryParse('$rawDate') ?? DateTime.now();
    return FieldNote(
      id: id,
      title: data['title'] as String? ?? 'Untitled note',
      location: data['location'] as String? ?? 'Unknown location',
      category: data['category'] as String? ?? 'General',
      summary: data['summary'] as String? ?? '',
      createdAt: date,
      isSynced: data['isSynced'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'location': location,
        'category': category,
        'summary': summary,
        'createdAt': Timestamp.fromDate(createdAt),
        'isSynced': isSynced,
      };
}
