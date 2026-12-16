import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config/app_localizations.dart';
import 'config/constants.dart';

/// Quản lý ngôn ngữ hiển thị của ứng dụng (lưu lại trong SharedPreferences).
class LocaleService extends ChangeNotifier {
  Locale _locale = AppLocalizations.viLocale;

  Locale get locale => _locale;

  /// Đọc ngôn ngữ đã lưu (mặc định là tiếng Việt).
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(AppConstants.languageKey);
    if (languageCode == 'ja') {
      _locale = AppLocalizations.jaLocale;
    } else {
      _locale = AppLocalizations.viLocale;
    }
    notifyListeners();
  }

  /// Đổi ngôn ngữ và lưu lại lựa chọn.
  Future<void> changeLanguage(String languageCode) async {
    _locale = languageCode == 'ja'
        ? AppLocalizations.jaLocale
        : AppLocalizations.viLocale;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.languageKey, _locale.languageCode);
  }
}
