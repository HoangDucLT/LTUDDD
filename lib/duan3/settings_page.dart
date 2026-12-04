import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'services/app_settings.dart';
import 'user_database.dart';
import 'utils/logout_dialog.dart';
import 'widgets/circle_icon.dart';

/// GD 4 · Màn hình Cài đặt (mở từ icon bánh răng ở tab Tài khoản)
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _receiveNotifications = true;
  late bool _rememberLogin;

  String _selectedLanguage = 'Tiếng Việt';
  String _selectedFontSize = 'Vừa';

  @override
  void initState() {
    super.initState();
    _rememberLogin = UserDatabase.rememberLogin;
  }

  double get _fontScale {
    switch (_selectedFontSize) {
      case 'Nhỏ':
      case 'Small':
        return 0.85;
      case 'Lớn':
      case 'Large':
        return 1.15;
      case 'Rất lớn':
      case 'Extra Large':
        return 1.3;
      default:
        return 1.0;
    }
  }

  final Map<String, Map<String, String>> _localizedTexts = {
    'Tiếng Việt': {
      'title': 'Cài đặt',
      'group1': 'TÀI KHOẢN',
      'notif': 'Nhận thông báo',
      'darkMode': 'Chế độ tối',
      'remember': 'Nhớ đăng nhập',
      'lastLogin': 'Lần đăng nhập gần nhất',
      'group2': 'ỨNG DỤNG',
      'lang': 'Ngôn ngữ',
      'fontSize': 'Cỡ chữ',
      'about': 'Về ứng dụng',
      'version': 'Phiên bản 1.0.0',
      'logout': 'Đăng xuất',
      'logoutTitle': 'Xác nhận đăng xuất',
      'logoutMsg': 'Bạn có chắc chắn muốn đăng xuất khỏi ứng dụng không?',
      'cancel': 'Hủy',
      'selectLang': 'Chọn ngôn ngữ',
      'selectFont': 'Chọn cỡ chữ',
    },
    'English': {
      'title': 'Settings',
      'group1': 'ACCOUNT',
      'notif': 'Receive notifications',
      'darkMode': 'Dark mode',
      'remember': 'Remember login',
      'lastLogin': 'Last login time',
      'group2': 'APPLICATION',
      'lang': 'Language',
      'fontSize': 'Font size',
      'about': 'About app',
      'version': 'Version 1.0.0',
      'logout': 'Log out',
      'logoutTitle': 'Confirm Logout',
      'logoutMsg': 'Are you sure you want to log out of the application?',
      'cancel': 'Cancel',
      'selectLang': 'Select Language',
      'selectFont': 'Select Font Size',
    },
    'Français': {
      'title': 'Paramètres',
      'group1': 'COMPTE',
      'notif': 'Recevoir des notifications',
      'darkMode': 'Mode sombre',
      'remember': 'Se souvenir de moi',
      'lastLogin': 'Dernière connexion',
      'group2': 'APPLICATION',
      'lang': 'Langue',
      'fontSize': 'Taille de police',
      'about': 'À propos de l application',
      'version': 'Version 1.0.0',
      'logout': 'Se déconnecter',
      'logoutTitle': 'Confirmer la déconnexion',
      'logoutMsg': 'Voulez-vous vraiment vous déconnecter ?',
      'cancel': 'Annuler',
      'selectLang': 'Choisir la langue',
      'selectFont': 'Choisir la taille de police',
    },
    '日本語': {
      'title': '設定',
      'group1': 'アカウント',
      'notif': '通知を受け取る',
      'darkMode': 'ダークモード',
      'remember': 'ログイン状態を保存',
      'lastLogin': '最終ログイン日時',
      'group2': 'アプリ',
      'lang': '言語',
      'fontSize': 'フォントサイズ',
      'about': 'アプリについて',
      'version': 'バージョン 1.0.0',
      'logout': 'ログアウト',
      'logoutTitle': 'ログアウトの確認',
      'logoutMsg': '本当にログアウトしますか？',
      'cancel': 'キャンセル',
      'selectLang': '言語を選択',
      'selectFont': 'フォントサイズを選択',
    },
  };

  String _getText(String key) {
    return _localizedTexts[_selectedLanguage]?[key] ?? _localizedTexts['Tiếng Việt']![key]!;
  }

  List<String> get _fontSizeOptions {
    if (_selectedLanguage == 'English') {
      return ['Small', 'Medium', 'Large', 'Extra Large'];
    }
    return ['Nhỏ', 'Vừa', 'Lớn', 'Rất lớn'];
  }

  void _showSelectionBottomSheet({
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelect,
  }) {
    final isDark = AppColors.isDark(context);
    final textColor = AppColors.textPrimaryOf(context);

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceOf(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: AppSizes.s12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSizes.s16),
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18 * _fontScale,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              Divider(height: 1, color: AppColors.dividerOf(context)),
              ...options.map((option) {
                final isSelected = option == currentValue;
                return ListTile(
                  title: Text(
                    option,
                    style: TextStyle(
                      fontSize: 15 * _fontScale,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.blue : textColor,
                    ),
                  ),
                  trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
                  onTap: () {
                    onSelect(option);
                    Navigator.pop(sheetContext);
                  },
                );
              }),
              const SizedBox(height: AppSizes.s12),
            ],
          ),
        );
      },
    );
  }

  TextStyle _titleStyle() =>
      TextStyle(color: AppColors.textPrimaryOf(context), fontSize: 15 * _fontScale);

  TextStyle _subtitleStyle(double size) =>
      TextStyle(color: AppColors.textSecondaryOf(context), fontSize: size * _fontScale);

  Widget _groupTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16, vertical: AppSizes.s8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12 * _fontScale,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondaryOf(context),
        ),
      ),
    );
  }

  Widget _divider() => Divider(height: 1, indent: 72, color: AppColors.dividerOf(context));

  Widget _switchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    Widget? subtitle,
  }) {
    return SwitchListTile(
      secondary: CircleIcon(icon),
      title: Text(title, style: _titleStyle()),
      subtitle: subtitle,
      value: value,
      activeColor: Colors.blue,
      onChanged: onChanged,
    );
  }

  Widget _arrowTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleIcon(icon),
      title: Text(title, style: _titleStyle()),
      subtitle: Text(subtitle, style: _subtitleStyle(13)),
      trailing: Icon(Icons.chevron_right, color: AppColors.textSecondaryOf(context)),
      onTap: onTap,
    );
  }

  Widget _accountGroup(bool isDark) {
    return Container(
      color: AppColors.surfaceOf(context),
      child: Column(
        children: [
          _switchTile(
            icon: Icons.notifications_outlined,
            title: _getText('notif'),
            value: _receiveNotifications,
            onChanged: (value) => setState(() => _receiveNotifications = value),
          ),
          _divider(),
          _switchTile(
            icon: Icons.dark_mode_outlined,
            title: _getText('darkMode'),
            value: isDark,
            onChanged: AppSettings.setDarkMode,
          ),
          _divider(),
          _switchTile(
            icon: Icons.lock_clock_outlined,
            title: _getText('remember'),
            subtitle: _rememberLogin
                ? Text(
                    '${_getText('lastLogin')}: ${UserDatabase.getLastLoginFormatted()}',
                    style: _subtitleStyle(12),
                  )
                : null,
            value: _rememberLogin,
            onChanged: (value) {
              setState(() {
                _rememberLogin = value;
                UserDatabase.rememberLogin = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _appGroup() {
    return Container(
      color: AppColors.surfaceOf(context),
      child: Column(
        children: [
          _arrowTile(
            icon: Icons.language,
            title: _getText('lang'),
            subtitle: _selectedLanguage,
            onTap: () => _showSelectionBottomSheet(
              title: _getText('selectLang'),
              options: const ['Tiếng Việt', 'English', 'Français', '日本語'],
              currentValue: _selectedLanguage,
              onSelect: _changeLanguage,
            ),
          ),
          _divider(),
          _arrowTile(
            icon: Icons.text_fields,
            title: _getText('fontSize'),
            subtitle: _selectedFontSize,
            onTap: () => _showSelectionBottomSheet(
              title: _getText('selectFont'),
              options: _fontSizeOptions,
              currentValue: _selectedFontSize,
              onSelect: (val) => setState(() => _selectedFontSize = val),
            ),
          ),
          _divider(),
          _arrowTile(
            icon: Icons.info_outline,
            title: _getText('about'),
            subtitle: _getText('version'),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'ShopEasy',
              applicationVersion: '1.0.0',
            ),
          ),
        ],
      ),
    );
  }

  void _changeLanguage(String value) {
    setState(() {
      _selectedLanguage = value;
      if (value == 'English' && _selectedFontSize == 'Vừa') {
        _selectedFontSize = 'Medium';
      } else if (value == 'Tiếng Việt' && _selectedFontSize == 'Medium') {
        _selectedFontSize = 'Vừa';
      }
    });
  }

  Widget _logoutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16),
      child: OutlinedButton(
        onPressed: () => confirmLogout(
          context,
          title: _getText('logoutTitle'),
          message: _getText('logoutMsg'),
          cancelLabel: _getText('cancel'),
          confirmLabel: _getText('logout'),
        ),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: Colors.red),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          _getText('logout'),
          style: TextStyle(
            color: Colors.red,
            fontSize: 16 * _fontScale,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppSettings.isDarkMode,
      builder: (context, isDark, _) {
        return Scaffold(
          backgroundColor: AppColors.backgroundOf(context),
          appBar: AppBar(
            title: Text(
              _getText('title'),
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontWeight: FontWeight.bold,
                fontSize: 18 * _fontScale,
              ),
            ),
            backgroundColor: AppColors.surfaceOf(context),
            surfaceTintColor: Colors.transparent,
            elevation: 0.5,
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(vertical: AppSizes.s16),
            children: [
              _groupTitle(_getText('group1')),
              _accountGroup(isDark),
              const SizedBox(height: AppSizes.s24),
              _groupTitle(_getText('group2')),
              _appGroup(),
              const SizedBox(height: 32),
              _logoutButton(),
            ],
          ),
        );
      },
    );
  }
}
