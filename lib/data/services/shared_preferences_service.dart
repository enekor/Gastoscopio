import 'dart:convert';

import 'package:cashly/data/services/login_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static final SharedPreferencesService _instance =
      SharedPreferencesService._internal();

  factory SharedPreferencesService() {
    return _instance;
  }

  SharedPreferencesService._internal();

  Future<void> setStringValue(SharedPreferencesKeys key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key.toString(), value);
  }

  Future<String?> getStringValue(SharedPreferencesKeys key) async {
    final prefs = await SharedPreferences.getInstance();
    var ret = prefs.getString(key.toString());
    return ret;
  }

  Future<double?> getDoubleValue(SharedPreferencesKeys key) async {
    final prefs = await SharedPreferences.getInstance();
    var ret = prefs.getDouble(key.toString());
    return ret;
  }

  Future<void> setDoubleValue(SharedPreferencesKeys key, double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(key.toString(), value);
  }

  Future<List<String>> getStringListValue(SharedPreferencesKeys key) async {
    final prefs = await SharedPreferences.getInstance();
    var ret = prefs.getString(key.toString());
    return List<String>.from(jsonDecode(ret ?? '[]'));
  }

  Future<void> setStringListValue(
    SharedPreferencesKeys key,
    List<String> value,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key.toString(), jsonEncode(value));
  }

  Future<void> setBoolValue(SharedPreferencesKeys key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key.toString(), value);
  }

  Future<bool?> getBoolValue(SharedPreferencesKeys key) async {
    final prefs = await SharedPreferences.getInstance();
    var ret = prefs.getBool(key.toString());
    return ret;
  }

  Future<void> remove(SharedPreferencesKeys key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key.toString());
  }

  Future<void> haveToUpload() async {
    final prefs = await SharedPreferences.getInstance();
    var ret = prefs.getInt(SharedPreferencesKeys.numberOfMovements.toString());
    if (ret == null || ret <= 4) {
      ret ??= 0;
      ret++;

      await prefs.setInt(
        SharedPreferencesKeys.numberOfMovements.toString(),
        ret,
      );

      return;
    }

    await LoginService().uploadDatabase();

    await prefs.setInt(SharedPreferencesKeys.numberOfMovements.toString(), 1);
  }
}

enum SharedPreferencesKeys {
  isFirstStartup('is_first_startup'),
  apiKey('api_key'),
  currency('currency'),
  avatarColor('avatar_color'),
  isSvgAvatar('is_svg_avatar'),
  numberOfMovements('number_of_movements'),
  isOpaqueBottomNav('is_opaque_bottom_nav'),
  selectedLanguage('selected_language'),
  backgroundImage('background_image'),
  savingGoal('saving_goal'),
  notificationListenerEnabled('notification_listener_enabled'),
  googleWalletNotificationsEnabled('google_wallet_notifications_enabled'),
  notificationAllowedApps('notification_allowed_apps'),
  notificationAllowedAppsCredit('notification_allowed_apps_credit'),
  creditCardBillingCycle('credit_card_billing_cycle'),
  creditCardBillingDay('credit_card_billing_day'),
  creditCardDefaultLimit('credit_card_default_limit'),
  classificationOverrides('classification_overrides'),
  classificationNames('classification_names'),
  themeVariant('theme_variant'),
  creditCardHolderName('credit_card_holder_name'),
  designSystem('design_system'),
  notificationBannerDismissed('notification_banner_dismissed'),
  // Read natively by TransactionNotificationListener.kt as
  // "flutter.credit_card_notifications_paused": keep both names in sync.
  creditCardNotificationsPaused('credit_card_notifications_paused'),
  creditCardWeeklySummaryPaused('credit_card_weekly_summary_paused');

  final String value;
  const SharedPreferencesKeys(this.value);

  @override
  String toString() => value;
}
