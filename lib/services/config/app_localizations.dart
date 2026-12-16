import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Đa ngôn ngữ cho ứng dụng: Tiếng Việt và Tiếng Nhật.
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static const Locale viLocale = Locale('vi', 'VN');
  static const Locale jaLocale = Locale('ja', 'JP');

  static const List<Locale> supportedLocales = [viLocale, jaLocale];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  bool get isJapanese => locale.languageCode == 'ja';

  /// Tên ngôn ngữ hiển thị trên giao diện.
  String get languageName => isJapanese ? '日本語' : 'Tiếng Việt';

  /// Lấy chuỗi theo mã khoá, mặc định là tiếng Việt.
  String t(String key) {
    final strings = _strings[locale.languageCode] ?? _strings['vi']!;
    return strings[key] ?? _strings['vi']![key] ?? key;
  }

  static const Map<String, Map<String, String>> _strings = {
    'vi': {
      // Chung
      'language': 'Ngôn ngữ',
      'generalError': 'Có lỗi xảy ra. Vui lòng thử lại sau.',
      // Đăng nhập
      'loginTagline': 'Đăng nhập để tiếp tục',
      'emailLabel': 'Email',
      'emailHint': 'Nhập địa chỉ email',
      'emailRequired': 'Vui lòng nhập email',
      'emailInvalid': 'Email không hợp lệ',
      'passwordLabel': 'Mật khẩu',
      'passwordHint': 'Nhập mật khẩu',
      'passwordRequired': 'Vui lòng nhập mật khẩu',
      'passwordTooShort': 'Mật khẩu phải có ít nhất 6 ký tự',
      'loginButton': 'Đăng nhập',
      'loginFailed': 'Email hoặc mật khẩu không chính xác',
      'noAccount': 'Chưa có tài khoản? ',
      'registerNow': 'Đăng ký ngay',
      // Hồ sơ
      'noUserInfo': 'Không có thông tin người dùng',
      'profileSuccess': 'Cập nhật thông tin thành công',
      'profileUpdateFailed': 'Không thể cập nhật thông tin. Vui lòng thử lại sau.',
      'orderHistoryLoadFailed':
          'Không thể tải lịch sử đơn hàng. Vui lòng thử lại sau.',
      'pointsSuffix': 'điểm',
      'personalInfo': 'Thông tin cá nhân',
      'cancel': 'Hủy',
      'edit': 'Sửa',
      'fullNameLabel': 'Họ và tên',
      'fullNameRequired': 'Vui lòng nhập họ và tên',
      'phoneLabel': 'Số điện thoại',
      'phoneRequired': 'Vui lòng nhập số điện thoại',
      'phoneInvalid': 'Số điện thoại không hợp lệ',
      'addressLabel': 'Địa chỉ',
      'addressRequired': 'Vui lòng nhập địa chỉ',
      'saveInfo': 'Lưu thông tin',
      'orderHistory': 'Lịch sử đơn hàng',
    },
    'ja': {
      // 共通
      'language': '言語',
      'generalError': 'エラーが発生しました。しばらくしてから再度お試しください。',
      // ログイン
      'loginTagline': 'ログインしてください',
      'emailLabel': 'メールアドレス',
      'emailHint': 'メールアドレスを入力',
      'emailRequired': 'メールアドレスを入力してください',
      'emailInvalid': 'メールアドレスが無効です',
      'passwordLabel': 'パスワード',
      'passwordHint': 'パスワードを入力',
      'passwordRequired': 'パスワードを入力してください',
      'passwordTooShort': 'パスワードは6文字以上で入力してください',
      'loginButton': 'ログイン',
      'loginFailed': 'メールアドレスまたはパスワードが正しくありません',
      'noAccount': 'アカウントをお持ちでない方は',
      'registerNow': '新規登録',
      // プロフィール
      'noUserInfo': 'ユーザー情報がありません',
      'profileSuccess': '情報を更新しました',
      'profileUpdateFailed': '情報を更新できませんでした。後でもう一度お試しください。',
      'orderHistoryLoadFailed': '注文履歴を読み込めませんでした。後でもう一度お試しください。',
      'pointsSuffix': 'ポイント',
      'personalInfo': '個人情報',
      'cancel': 'キャンセル',
      'edit': '編集',
      'fullNameLabel': '氏名',
      'fullNameRequired': '氏名を入力してください',
      'phoneLabel': '電話番号',
      'phoneRequired': '電話番号を入力してください',
      'phoneInvalid': '電話番号が無効です',
      'addressLabel': '住所',
      'addressRequired': '住所を入力してください',
      'saveInfo': '情報を保存',
      'orderHistory': '注文履歴',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['vi', 'ja'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture<AppLocalizations>(AppLocalizations(locale));

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
