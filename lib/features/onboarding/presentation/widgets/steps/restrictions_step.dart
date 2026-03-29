import 'package:flutter/material.dart';

import '../../../../../core/domain/models/injury_restriction_model.dart';
import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class RestrictionsStep extends StatelessWidget {
  const RestrictionsStep({
    required this.restrictions,
    required this.onUpsertRestriction,
    required this.onRemoveRestriction,
    super.key,
  });

  final List<OnboardingRestrictionInput> restrictions;
  final ValueChanged<OnboardingRestrictionInput> onUpsertRestriction;
  final ValueChanged<String> onRemoveRestriction;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Injuries and restrictions',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: () => _openEditor(context),
                icon: const Icon(Icons.add),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Optional. Add areas to avoid or modify for safer recommendations.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          if (restrictions.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('No restrictions added.'),
            )
          else
            Column(
              children: restrictions
                  .map(
                    (item) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        title: Text(item.bodyRegion),
                        subtitle: Text(
                          '${_titleCase(item.restrictionType.name)} • ${_titleCase(item.severity.name)}'
                          '${item.notes == null || item.notes!.isEmpty ? '' : '\n${item.notes}'}',
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') {
                              _openEditor(context, initial: item);
                            }
                            if (value == 'delete') {
                              onRemoveRestriction(item.id);
                            }
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(value: 'edit', child: Text('Edit')),
                            PopupMenuItem(
                                value: 'delete', child: Text('Remove')),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
        ],
      ),
    );
  }

  Future<void> _openEditor(
    BuildContext context, {
    OnboardingRestrictionInput? initial,
  }) async {
    final result = await showDialog<OnboardingRestrictionInput>(
      context: context,
      builder: (context) => _RestrictionEditorDialog(initial: initial),
    );

    if (result != null) {
      onUpsertRestriction(result);
    }
  }

  String _titleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}

class _RestrictionEditorDialog extends StatefulWidget {
  const _RestrictionEditorDialog({this.initial});

  final OnboardingRestrictionInput? initial;

  @override
  State<_RestrictionEditorDialog> createState() =>
      _RestrictionEditorDialogState();
}

class _RestrictionEditorDialogState extends State<_RestrictionEditorDialog> {
  late final TextEditingController _bodyRegionController;
  late final TextEditingController _notesController;
  late RestrictionType _restrictionType;
  late RestrictionSeverity _severity;

  @override
  void initState() {
    super.initState();
    _bodyRegionController = TextEditingController(
      text: widget.initial?.bodyRegion ?? '',
    );
    _notesController = TextEditingController(text: widget.initial?.notes ?? '');
    _restrictionType =
        widget.initial?.restrictionType ?? RestrictionType.injury;
    _severity = widget.initial?.severity ?? RestrictionSeverity.medium;
  }

  @override
  void dispose() {
    _bodyRegionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title:
          Text(widget.initial == null ? 'Add restriction' : 'Edit restriction'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _bodyRegionController,
              decoration: const InputDecoration(
                labelText: 'Body region',
                hintText: 'e.g. Lower back',
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<RestrictionType>(
              initialValue: _restrictionType,
              items: RestrictionType.values
                  .map(
                    (value) => DropdownMenuItem(
                      value: value,
                      child: Text(_titleCase(value.name)),
                    ),
                  )
                  .toList(growable: false),
              onChanged: (value) {
                if (value == null) return;
                setState(() => _restrictionType = value);
              },
              decoration: const InputDecoration(labelText: 'Type'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<RestrictionSeverity>(
              initialValue: _severity,
              items: RestrictionSeverity.values
                  .map(
                    (value) => DropdownMenuItem(
                      value: value,
                      child: Text(_titleCase(value.name)),
                    ),
                  )
                  .toList(growable: false),
              onChanged: (value) {
                if (value == null) return;
                setState(() => _severity = value);
              },
              decoration: const InputDecoration(labelText: 'Severity'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final bodyRegion = _bodyRegionController.text.trim();
            if (bodyRegion.isEmpty) {
              return;
            }
            Navigator.of(context).pop(
              OnboardingRestrictionInput(
                id: widget.initial?.id ?? '',
                bodyRegion: bodyRegion,
                restrictionType: _restrictionType,
                severity: _severity,
                notes: _notesController.text.trim().isEmpty
                    ? null
                    : _notesController.text.trim(),
              ),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }

  String _titleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
