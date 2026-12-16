import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:xangdau_app/services/config/app_localizations.dart';
import 'package:xangdau_app/services/config/themes.dart';
import 'package:xangdau_app/services/locale_service.dart';

/// Nút chọn ngôn ngữ hiển thị (Tiếng Việt / 日本語).
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localeService = Provider.of<LocaleService>(context);
    final l10n = AppLocalizations.of(context);

    return PopupMenuButton<String>(
      tooltip: l10n.t('language'),
      onSelected: (languageCode) =>
          localeService.changeLanguage(languageCode),
      itemBuilder: (context) => [
        CheckedPopupMenuItem<String>(
          value: 'vi',
          checked: localeService.locale.languageCode == 'vi',
          child: const Text('Tiếng Việt'),
        ),
        CheckedPopupMenuItem<String>(
          value: 'ja',
          checked: localeService.locale.languageCode == 'ja',
          child: const Text('日本語'),
        ),
      ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.language, size: 18, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            l10n.languageName,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.primary,
            ),
          ),
          const Icon(Icons.arrow_drop_down, color: AppColors.primary),
        ],
      ),
    );
  }
}
