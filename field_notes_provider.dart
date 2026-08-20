import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/field_note.dart';
import '../services/connectivity_service.dart';
import '../services/field_notes_repository.dart';

final fieldNotesRepositoryProvider = Provider<FieldNotesRepository>((ref) => FieldNotesRepository());

final fieldNotesProvider = StreamProvider<List<FieldNote>>((ref) {
  return ref.watch(fieldNotesRepositoryProvider).watchNotes();
});

class NotesSearchNotifier extends Notifier<String> {
  final SearchDebouncer _debouncer = SearchDebouncer();

  @override
  String build() {
    ref.onDispose(_debouncer.dispose);
    return '';
  }

  void update(String value) {
    _debouncer.run(const Duration(milliseconds: 300), () => state = value.trim().toLowerCase());
  }
}

final notesSearchProvider = NotifierProvider<NotesSearchNotifier, String>(NotesSearchNotifier.new);

final filteredNotesProvider = Provider<AsyncValue<List<FieldNote>>>((ref) {
  final query = ref.watch(notesSearchProvider);
  final notes = ref.watch(fieldNotesProvider);
  return notes.whenData((items) {
    if (query.isEmpty) return items;
    return items.where((note) {
      final haystack = '${note.title} ${note.location} ${note.category} ${note.summary}'.toLowerCase();
      return haystack.contains(query);
    }).toList();
  });
});

class LocationPermissionState {
  const LocationPermissionState({required this.isGranted, required this.message});
  final bool isGranted;
  final String message;
}

class LocationPermissionNotifier extends Notifier<LocationPermissionState> {
  @override
  LocationPermissionState build() => const LocationPermissionState(
        isGranted: true,
        message: 'Location services ready',
      );

  void simulateDenied() => state = const LocationPermissionState(
        isGranted: false,
        message: 'Location permission is unavailable. You can continue using cached notes.',
      );
}

final locationPermissionProvider = NotifierProvider<LocationPermissionNotifier, LocationPermissionState>(
  LocationPermissionNotifier.new,
);
