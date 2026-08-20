import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../models/field_note.dart';
import '../providers/field_notes_provider.dart';
import '../services/connectivity_service.dart';
import '../theme/app_theme.dart';
import '../widgets/state_views.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivity = ref.watch(connectivityProvider);
    final notes = ref.watch(filteredNotesProvider);
    final permission = ref.watch(locationPermissionProvider);
    final isOnline = connectivity.value ?? true;

    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('FieldNotes'), Text('Week 5 · Offline-aware workspace', style: TextStyle(fontSize: 11, color: AppTheme.muted))]),
        actions: [IconButton(onPressed: () => ref.read(locationPermissionProvider.notifier).simulateDenied(), icon: const Icon(Icons.location_on_outlined))],
      ),
      body: Column(children: [
        if (!isOnline) const OfflineBanner(),
        Expanded(child: RefreshIndicator(onRefresh: () async => ref.invalidate(fieldNotesProvider), child: ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 32), children: [
          _HeaderCard(isOnline: isOnline),
          const SizedBox(height: 18),
          if (!permission.isGranted) _PermissionCard(message: permission.message),
          if (!permission.isGranted) const SizedBox(height: 14),
          TextField(onChanged: (value) => ref.read(notesSearchProvider.notifier).update(value), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search notes, locations, or categories')),
          const SizedBox(height: 18),
          Text('Recent notes', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          notes.when(
            loading: () => const SizedBox(height: 260, child: LoadingStateView()),
            error: (_, __) => SizedBox(height: 260, child: ErrorStateView(onRetry: () => ref.invalidate(fieldNotesProvider))),
            data: (items) => items.isEmpty ? const SizedBox(height: 260, child: EmptyStateView()) : Column(children: items.map((note) => _NoteCard(note: note)).toList()),
          ),
        ]))),
      ]),
      floatingActionButton: FloatingActionButton.extended(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('New note')),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.isOnline});
  final bool isOnline;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(24)), child: Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Good morning', style: TextStyle(color: Colors.white70)), SizedBox(height: 5), Text('Keep your field work moving.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 21)), SizedBox(height: 8), Text('Your notes stay available when signal drops.', style: TextStyle(color: Colors.white70))])), Container(width: 48, height: 48, decoration: BoxDecoration(color: Colors.white.withOpacity(.14), shape: BoxShape.circle), child: Icon(isOnline ? Icons.cloud_done_rounded : Icons.cloud_off_rounded, color: Colors.white))]));
}

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [const Icon(Icons.info_outline, color: Colors.deepOrange), const SizedBox(width: 12), Expanded(child: Text(message, style: Theme.of(context).textTheme.bodySmall))])));
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({required this.note});
  final FieldNote note;
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 12), child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Expanded(child: Text(note.title, style: Theme.of(context).textTheme.titleMedium)), Icon(note.isSynced ? Icons.check_circle : Icons.sync, size: 18, color: note.isSynced ? Colors.green : AppTheme.accent)]), const SizedBox(height: 8), Text(note.summary, style: Theme.of(context).textTheme.bodySmall), const SizedBox(height: 13), Row(children: [const Icon(Icons.place_outlined, size: 16, color: AppTheme.primary), const SizedBox(width: 4), Expanded(child: Text(note.location, style: Theme.of(context).textTheme.bodySmall)), Text(DateFormat('MMM d').format(note.createdAt), style: Theme.of(context).textTheme.bodySmall)]), const SizedBox(height: 12), Chip(label: Text(note.category), visualDensity: VisualDensity.compact)]));
}
