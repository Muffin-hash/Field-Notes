import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:asl_internship_mobile_week5/providers/field_notes_provider.dart';

void main() {
  test('search input is debounced before provider state updates', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final values = <String>[];
    final subscription = container.listen(notesSearchProvider, (_, next) => values.add(next));
    addTearDown(subscription.close);

    container.read(notesSearchProvider.notifier).update('river');
    expect(container.read(notesSearchProvider), isEmpty);

    await Future<void>.delayed(const Duration(milliseconds: 350));
    expect(container.read(notesSearchProvider), 'river');
  });
}
