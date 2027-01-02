// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get tabHome => 'Beranda';

  @override
  String get tabToday => 'Hari Ini';

  @override
  String get tabMemorization => 'Hafalan';

  @override
  String get tabTadarus => 'Tadarus';

  @override
  String get tabFasting => 'Puasa';

  @override
  String get retry => 'Coba lagi';

  @override
  String get cancel => 'Batal';

  @override
  String get startupFailureTitle => 'Catatan belum bisa dibuka';

  @override
  String get startupFailureUnreadable =>
      'Kunci catatan di HP ini sudah tidak ada, jadi catatan lama tidak bisa dibaca lagi.';

  @override
  String get startupFailureTemporary =>
      'Catatanmu masih tersimpan. Coba lagi sebentar lagi.';

  @override
  String get startOver => 'Mulai dari awal';

  @override
  String get startOverConfirmTitle => 'Hapus catatan lama?';

  @override
  String get startOverConfirmBody => 'Catatan lama tidak bisa dikembalikan.';

  @override
  String get deleteRecords => 'Hapus catatan';
}
