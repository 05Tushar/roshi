import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/ai_key_controller.dart';
import '../models/ai_key_state.dart';

class AiKeyManagementCard extends ConsumerStatefulWidget {
  const AiKeyManagementCard({
    super.key,
    this.title = 'Gemini API key',
    this.subtitle =
        'Paste your Gemini / Google AI Studio API key. Stored securely on-device.',
    this.compact = false,
  });

  final String title;
  final String subtitle;
  final bool compact;

  @override
  ConsumerState<AiKeyManagementCard> createState() =>
      _AiKeyManagementCardState();
}

class _AiKeyManagementCardState extends ConsumerState<AiKeyManagementCard> {
  late final TextEditingController _keyController;
  bool _obscureKey = true;

  @override
  void initState() {
    super.initState();
    _keyController = TextEditingController();
  }

  @override
  void dispose() {
    _keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aiKeyControllerProvider);
    final controller = ref.read(aiKeyControllerProvider.notifier);

    if (!state.isInitialized) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(widget.subtitle,
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _StatusBadge(status: state.status),
                if (state.maskedKey != null)
                  Text(
                    'Saved key: ${state.maskedKey}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (state.statusMessage != null)
              Text(
                state.statusMessage!,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            if (state.lastValidatedAt != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Last successful test: ${state.lastValidatedAt!.toLocal()}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 14),
            TextField(
              controller: _keyController,
              obscureText: _obscureKey,
              enableSuggestions: false,
              autocorrect: false,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: state.hasKey ? 'Replace API key' : 'Paste API key',
                hintText: 'AIza...',
                suffixIcon: IconButton(
                  tooltip: _obscureKey ? 'Show key' : 'Hide key',
                  icon: Icon(
                    _obscureKey ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() => _obscureKey = !_obscureKey);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: state.isBusy
                      ? null
                      : () async {
                          await controller
                              .saveOrReplaceKey(_keyController.text);
                          if (!mounted) return;
                          _keyController.clear();
                        },
                  icon: const Icon(Icons.save_outlined),
                  label: Text(state.hasKey ? 'Replace key' : 'Save key'),
                ),
                OutlinedButton.icon(
                  onPressed: state.isBusy
                      ? null
                      : () async {
                          await controller.testKey();
                        },
                  icon: const Icon(Icons.verified_outlined),
                  label: const Text('Test key'),
                ),
                TextButton.icon(
                  onPressed: state.isBusy || !state.hasKey
                      ? null
                      : () async {
                          await controller.deleteKey();
                        },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete key'),
                ),
              ],
            ),
            if (!widget.compact) ...[
              const SizedBox(height: 8),
              Text(
                'Roshi never stores the raw key in local database logs. It is only kept in secure device storage.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final AiKeyDisplayStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = _colorsForStatus(context, status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.$1,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        _labelForStatus(status),
        style: TextStyle(
          color: colors.$2,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _labelForStatus(AiKeyDisplayStatus value) {
    switch (value) {
      case AiKeyDisplayStatus.notSet:
        return 'Not set';
      case AiKeyDisplayStatus.valid:
        return 'Valid';
      case AiKeyDisplayStatus.invalid:
        return 'Invalid';
      case AiKeyDisplayStatus.networkError:
        return 'Network error';
      case AiKeyDisplayStatus.testPending:
        return 'Test pending';
    }
  }

  (Color, Color) _colorsForStatus(
      BuildContext context, AiKeyDisplayStatus value) {
    final scheme = Theme.of(context).colorScheme;
    switch (value) {
      case AiKeyDisplayStatus.notSet:
        return (scheme.surfaceContainerHighest, scheme.onSurfaceVariant);
      case AiKeyDisplayStatus.valid:
        return (scheme.primaryContainer, scheme.onPrimaryContainer);
      case AiKeyDisplayStatus.invalid:
        return (scheme.errorContainer, scheme.onErrorContainer);
      case AiKeyDisplayStatus.networkError:
        return (scheme.tertiaryContainer, scheme.onTertiaryContainer);
      case AiKeyDisplayStatus.testPending:
        return (scheme.secondaryContainer, scheme.onSecondaryContainer);
    }
  }
}
