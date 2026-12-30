import 'dart:async';

import 'package:flutter/material.dart';

import 'app_localizations.dart';
import 'language_controller.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LanguageControllerScope.of(context);
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            localizations.chooseLanguage,
            style: textTheme.titleSmall,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<AppLanguage>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: AppLanguage.english,
                label: Text(localizations.englishLanguage),
              ),
              ButtonSegment(
                value: AppLanguage.tamil,
                label: Text(localizations.tamilLanguage),
              ),
            ],
            selected: {controller.language},
            style: ButtonStyle(
              minimumSize: const WidgetStatePropertyAll<Size?>(
                Size(48, 48),
              ),
            ),
            onSelectionChanged: (selection) {
              if (selection.isEmpty) return;
              unawaited(
                _saveLanguage(context, controller, selection.first),
              );
            },
          ),
        ),
        if (controller.hasPersistenceError) ...[
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(
              localizations.languagePersistenceWarning,
              style: textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          TextButton.icon(
            onPressed: () {
              unawaited(
                _saveLanguage(context, controller, controller.language),
              );
            },
            icon: const Icon(Icons.refresh_rounded),
            label: Text(localizations.saveLanguage),
          ),
        ],
      ],
    );
  }

  Future<void> _saveLanguage(
    BuildContext context,
    LanguageController controller,
    AppLanguage language,
  ) async {
    try {
      await controller.setLanguage(language);
    } on Exception {
      if (!context.mounted || controller.language != language) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).languageSaveError),
        ),
      );
    }
  }
}
