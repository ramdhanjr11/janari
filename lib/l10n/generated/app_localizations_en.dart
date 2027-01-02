// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tabHome => 'Home';

  @override
  String get tabToday => 'Today';

  @override
  String get tabMemorization => 'Memorization';

  @override
  String get tabTadarus => 'Tadarus';

  @override
  String get tabFasting => 'Fasting';

  @override
  String get retry => 'Try again';

  @override
  String get cancel => 'Cancel';

  @override
  String get startupFailureTitle => 'Your records cannot be opened yet';

  @override
  String get startupFailureUnreadable =>
      'The key for the records on this phone is gone, so the old records can no longer be read.';

  @override
  String get startupFailureTemporary =>
      'Your records are still saved. Please try again in a moment.';

  @override
  String get startOver => 'Start over';

  @override
  String get startOverConfirmTitle => 'Delete the old records?';

  @override
  String get startOverConfirmBody => 'The old records cannot be brought back.';

  @override
  String get deleteRecords => 'Delete records';
}
