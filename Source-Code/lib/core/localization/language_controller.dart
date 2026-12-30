import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../preferences/app_preferences_store.dart';
import 'app_localizations.dart';

class LanguageController extends ChangeNotifier {
  LanguageController({required AppPreferencesStore store}) : _store = store;

  final AppPreferencesStore _store;
  AppLanguage _language = AppLanguage.english;
  Object? _persistenceError;
  int _revision = 0;
  bool _disposed = false;

  AppLanguage get language => _language;
  Locale get locale => _language.locale;
  bool get hasPersistenceError => _persistenceError != null;

  Future<void> restore() async {
    final revisionAtStart = _revision;
    try {
      final code = await _store.readLanguageCode();
      if (_disposed || _revision != revisionAtStart || code == null) return;

      final restoredLanguage = AppLanguage.fromCode(code);
      if (restoredLanguage == null) {
        throw FormatException('Unsupported saved language: $code');
      }
      _language = restoredLanguage;
    } on Exception catch (error, stackTrace) {
      if (_disposed) return;
      if (_revision == revisionAtStart) _persistenceError = error;
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'WomenScope',
          context: ErrorDescription('while restoring the saved language'),
        ),
      );
    } finally {
      _notify();
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_disposed) {
      throw StateError(
        'Cannot change language after the controller is disposed.',
      );
    }
    if (language == _language && _persistenceError == null) return;

    final revision = ++_revision;
    _language = language;
    _persistenceError = null;
    _notify();

    try {
      await _store.writeLanguageCode(language.languageCode);
    } on Exception catch (error, stackTrace) {
      if (revision == _revision) {
        _persistenceError = error;
        _notify();
      }
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'WomenScope',
          context: ErrorDescription('while saving the selected language'),
        ),
      );
      rethrow;
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class LanguageControllerScope extends InheritedNotifier<LanguageController> {
  const LanguageControllerScope({
    required LanguageController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static LanguageController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<LanguageControllerScope>();
    assert(
      scope != null,
      'LanguageControllerScope is missing above this widget.',
    );
    return scope!.notifier!;
  }
}
