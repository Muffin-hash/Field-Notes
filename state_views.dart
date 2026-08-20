import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        color: const Color(0xFFFFF2D6),
        child: const Row(
          children: [
            Icon(Icons.cloud_off_rounded, size: 18, color: Color(0xFF93600B)),
            SizedBox(width: 8),
            Expanded(child: Text('You are offline. Showing the last-known data.', style: TextStyle(color: Color(0xFF754D08), fontWeight: FontWeight.w600))),
          ],
        ),
      );
}

class LoadingStateView extends StatelessWidget {
  const LoadingStateView({super.key, this.label = 'Loading your notes…'});
  final String label;
  @override
  Widget build(BuildContext context) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const CircularProgressIndicator(), const SizedBox(height: 14), Text(label)]));
}

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({super.key, this.title = 'Nothing here yet', this.message = 'New activity will appear here when it is available.'});
  final String title;
  final String message;
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(32), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.inbox_outlined, size: 54, color: AppTheme.muted), const SizedBox(height: 12), Text(title, style: Theme.of(context).textTheme.titleMedium), const SizedBox(height: 6), Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall)])));
}

class ErrorStateView extends StatelessWidget {
  const ErrorStateView({super.key, required this.onRetry});
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(32), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.sync_problem_outlined, size: 54, color: Colors.redAccent), const SizedBox(height: 12), Text('Could not refresh data', style: Theme.of(context).textTheme.titleMedium), const SizedBox(height: 6), Text('Your cached data is safe. Try again when the connection is stable.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall), const SizedBox(height: 16), OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh), label: const Text('Try again'))])));
}
