import 'package:cashly/data/services/background_task_service.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:cashly/classification/classification_service.dart';
import 'package:cashly/data/models/fixed_movement.dart';
import 'package:cashly/data/models/month.dart';
import 'package:cashly/data/models/movement_value.dart';
import 'package:cashly/data/services/locale_service.dart';
import 'package:cashly/data/services/login_service.dart';
import 'package:cashly/data/services/shared_preferences_service.dart';
import 'package:cashly/data/services/sqlite_service.dart';
import 'package:cashly/modules/gastoscopio/widgets/loading.dart';
import 'package:cashly/modules/settings.dart/widgets/developer_options_widget.dart';
import 'package:cashly/modules/settings.dart/widgets/backup_restore_widget.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:cashly/l10n/app_localizations.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:svg_flutter/svg.dart';
import 'package:cashly/modules/settings.dart/screens/device_pairing_screen.dart';
import 'package:cashly/modules/settings.dart/screens/learned_rules_screen.dart';
import 'package:cashly/modules/settings.dart/widgets/security_settings_card.dart';
import 'package:cashly/data/services/notification_capture_service.dart';
import 'package:cashly/theme/app_theme_variant.dart';
import 'package:cashly/theme/theme_controller.dart';
import 'package:cashly/theme/widgets/app_background.dart';
import 'package:cashly/theme/widgets/glass_card.dart';
import 'package:cashly/theme/widgets/section_header.dart';
import 'package:cashly/theme/widgets/app_segmented_control.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with WidgetsBindingObserver {
  String _currentCurrency = '€';
  bool _isSvg = false;
  bool _isOpaqueBottomNav = false;
  String _selectedLanguage = 'system';
  int _r = 255;
  int _g = 255;
  int _b = 255;
  bool _isLoggedIn = false;
  String? _backgroundImagePath;
  bool _notificationListenerEnabled = false;
  bool _notificationPermissionGranted = false;
  String _selectedAIModel = 'openai/gpt-oss-120b';
  List<String> _allowedApps = [];
  List<String> _allowedAppsCredit = [];
  bool _creditCapturePaused = false;
  bool _weeklySummaryPaused = false;
  final Map<String, String> _allowedAppNames = {};
  final Map<String, Uint8List> _allowedAppIcons = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadData();
    _checkLoginStatus();
    _loadNotificationSettings();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Refresh notification permission status when returning from system settings
      _loadNotificationSettings();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _checkLoginStatus() async {
    final loginService = LoginService();
    final isLoggedIn = await loginService.silentLogin();
    if (mounted) {
      setState(() {
        _isLoggedIn = isLoggedIn;
      });
    }
  }

  void _handleImportSuccess(Map<String, dynamic>? result) async {
    if (result == null) return;
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) => AlertDialog(
          title: Text(AppLocalizations.of(context)!.importingData),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Loading(context),
              const SizedBox(height: 16),
              Text('${AppLocalizations.of(context)!.saving} ${result['Movements'].length} movimientos'),
            ],
          ),
        ),
      );

      for (Month month in result['Months']) {
        await SqliteService().db.monthDao.insertMonth(month);
      }
      for (MovementValue movement in result['Movements']) {
        movement.category = movement.category?.trim();
        await SqliteService().db.movementValueDao.insertMovementValue(movement);
      }
      if (result.containsKey('FixedMovements')) {
        for (FixedMovement fixedMovement in result['FixedMovements']) {
          await SqliteService().db.fixedMovementDao.insertFixedMovement(fixedMovement);
        }
      }

      await LoginService().uploadDatabase();
      if (mounted) Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.dataImportedSuccessfully), behavior: SnackBarBehavior.floating),
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(AppLocalizations.of(context)!.importError),
          content: Text(e.toString()),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocalizations.of(context)!.accept))],
        ),
      );
    }
  }

  Future<void> _loadData() async {
    final prefs = SharedPreferencesService();
    final currency = await prefs.getStringValue(SharedPreferencesKeys.currency);
    final isSvg = await prefs.getBoolValue(SharedPreferencesKeys.isSvgAvatar);
    final avatarColor = await prefs.getStringValue(SharedPreferencesKeys.avatarColor);
    final isOpaque = await prefs.getBoolValue(SharedPreferencesKeys.isOpaqueBottomNav);
    final language = await prefs.getStringValue(SharedPreferencesKeys.selectedLanguage);
    final bg = await prefs.getStringValue(SharedPreferencesKeys.backgroundImage);

    if (mounted) {
      setState(() {
        if (currency != null) _currentCurrency = currency;
        if (isSvg != null) _isSvg = isSvg;
        if (avatarColor != null) {
          _r = int.tryParse(avatarColor.split(",")[0]) ?? 255;
          _g = int.tryParse(avatarColor.split(",")[1]) ?? 255;
          _b = int.tryParse(avatarColor.split(",")[2]) ?? 255;
        }
        if (isOpaque != null) _isOpaqueBottomNav = isOpaque;
        _selectedLanguage = language ?? 'system';
        _backgroundImagePath = bg;
      });
    }
  }

  Future<void> _saveCurrency(String currency) async {
    await SharedPreferencesService().setStringValue(SharedPreferencesKeys.currency, currency);
    setState(() => _currentCurrency = currency);
  }

  Future<void> _saveLogo() async {
    await SharedPreferencesService().setBoolValue(SharedPreferencesKeys.isSvgAvatar, _isSvg);
  }

  Future<void> _saveAvatarColor(int r, int g, int b) async {
    await SharedPreferencesService().setStringValue(SharedPreferencesKeys.avatarColor, '$r,$g,$b');
  }

  Future<void> _saveBottomNavStyle(bool isOpaque) async {
    await SharedPreferencesService().setBoolValue(SharedPreferencesKeys.isOpaqueBottomNav, isOpaque);
    setState(() => _isOpaqueBottomNav = isOpaque);
  }

  Future<void> _saveLanguageSetting(String languageCode) async {
    await LocaleService().setLocale(languageCode == 'system' ? null : languageCode);
  }

  Future<void> _selectBackgroundImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      String path = result.files.single.path!;
      await SharedPreferencesService().setStringValue(SharedPreferencesKeys.backgroundImage, path);
      setState(() => _backgroundImagePath = path);
    }
  }

  Future<void> _removeBackgroundImage() async {
    await SharedPreferencesService().setStringValue(SharedPreferencesKeys.backgroundImage, "");
    setState(() => _backgroundImagePath = null);
  }

  Future<void> _clearLearnedClassificationData() async {
    final localizations = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.model_training_outlined),
        title: Text(localizations.clearLearnedDataConfirmTitle),
        content: Text(localizations.clearLearnedDataConfirmContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(localizations.clearLearnedData),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await ClassificationService().clearLearnedData();
    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(localizations.learnedDataCleared),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _handleLogout() async {
    await LoginService().signOut();
    setState(() => _isLoggedIn = false);
  }

  Future<void> _handleLogin() async {
    final success = await LoginService().signIn();
    if (success.isSuccess) setState(() => _isLoggedIn = true);
  }

  Future<void> _loadNotificationSettings() async {
    final enabled = await SharedPreferencesService()
        .getBoolValue(SharedPreferencesKeys.notificationListenerEnabled);
    final permission = await NotificationCaptureService().isPermissionGranted();
    final allowed = await NotificationCaptureService().getAllowedApps();
    final allowedCredit = await NotificationCaptureService().getAllowedCreditApps();
    final creditPaused =
        await NotificationCaptureService().isCreditCapturePaused();
    final weeklyPaused = await BackgroundTaskService().isWeeklySummaryPaused();
    if (mounted) {
      setState(() {
        _notificationListenerEnabled = enabled ?? false;
        _notificationPermissionGranted = permission;
        _allowedApps = allowed;
        _allowedAppsCredit = allowedCredit;
        _creditCapturePaused = creditPaused;
        _weeklySummaryPaused = weeklyPaused;
      });
      _resolveAllowedAppInfo();
    }
  }

  Future<void> _resolveAllowedAppInfo() async {
    final service = NotificationCaptureService();
    final allApps = {..._allowedApps, ..._allowedAppsCredit};
    for (final pkg in allApps) {
      if (!_allowedAppNames.containsKey(pkg)) {
        try {
          final name = await service.getAppName(pkg);
          if (mounted) setState(() => _allowedAppNames[pkg] = name);
        } catch (_) {}
      }
      if (!_allowedAppIcons.containsKey(pkg)) {
        try {
          final icon = await service.getAppIcon(pkg);
          if (mounted && icon != null) {
            setState(() => _allowedAppIcons[pkg] = icon);
          }
        } catch (_) {}
      }
    }
  }

  Future<void> _removeAllowedApp(String packageName) async {
    await NotificationCaptureService().disallowApp(packageName);
    setState(() {
      _allowedApps.remove(packageName);
    });
  }

  Future<void> _removeAllowedAppCredit(String packageName) async {
    await NotificationCaptureService().disallowCreditApp(packageName);
    setState(() {
      _allowedAppsCredit.remove(packageName);
    });
  }

  Future<void> _showAddAppPicker() async {
    final alreadyInAnyList = {..._allowedApps, ..._allowedAppsCredit};
    final added = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _InstalledAppsPicker(
        alreadyAllowed: alreadyInAnyList,
      ),
    );

    if (added != null) {
      await NotificationCaptureService().allowApp(added);
      setState(() {
        _allowedApps.add(added);
      });
      _resolveAllowedAppInfo();
    }
  }

  Future<void> _showAddAppPickerCredit() async {
    final alreadyInAnyList = {..._allowedApps, ..._allowedAppsCredit};
    final added = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _InstalledAppsPicker(
        alreadyAllowed: alreadyInAnyList,
      ),
    );

    if (added != null) {
      await NotificationCaptureService().allowCreditApp(added);
      setState(() {
        _allowedAppsCredit.add(added);
      });
      _resolveAllowedAppInfo();
    }
  }

  Future<void> _toggleNotificationListener(bool value) async {
    // Save preference first, regardless of permission state
    await SharedPreferencesService().setBoolValue(
      SharedPreferencesKeys.notificationListenerEnabled,
      value,
    );
    setState(() => _notificationListenerEnabled = value);

    if (value) {
      final hasPermission =
          await NotificationCaptureService().isPermissionGranted();
      if (!hasPermission) {
        // Show explanation dialog before sending to system settings
        final shouldProceed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            icon: const Icon(Icons.notifications_active_outlined),
            title: Text(AppLocalizations.of(context)!.notificationListenerPermission),
            content: Text(AppLocalizations.of(context)!.notificationListenerPermissionExplanation),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(AppLocalizations.of(context)!.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(AppLocalizations.of(context)!.continueAction),
              ),
            ],
          ),
        );

        if (shouldProceed != true) {
          // User cancelled — revert preference
          await SharedPreferencesService().setBoolValue(
            SharedPreferencesKeys.notificationListenerEnabled,
            false,
          );
          setState(() => _notificationListenerEnabled = false);
          return;
        }

        // Open system settings and gracefully close the app.
        // Android kills the process when NotificationListenerService permission
        // is toggled. By finishing the activity first, we avoid the "app has
        // stopped" crash dialog. The preference is already saved above.
        NotificationCaptureService().openNotificationSettingsAndFinish();
      }
    }
    // The native Kotlin service (TransactionNotificationListener) runs
    // independently — Android manages its lifecycle. The permission toggle
    // in system settings is what actually enables/disables the listener.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.settings,
          style: const TextStyle(fontFamily: 'Pacifico'),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: AppBackground(
        imagePath: _backgroundImagePath,
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    SectionHeader(title: AppLocalizations.of(context)!.accountSection),
                    _buildAccountCard(context),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.personalization),
                    _buildThemeCard(context),
                    const SizedBox(height: 12),
                    _buildLanguageCard(context),
                    const SizedBox(height: 12),
                    _buildCurrencyCard(context),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.visualAspect),
                    _buildBackgroundImageCard(context),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.security),
                    const SecuritySettingsCard(),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.notificationListenerTitle),
                    _buildNotificationListenerCard(context),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.backupManagement),
                    const BackupRestoreWidget(),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.autoClassificationSection),
                    _buildClassificationCard(context),
                    const SizedBox(height: 24),

                    SectionHeader(
                      title: AppLocalizations.of(context)!.linkedDevices,
                    ),
                    _buildPairingCard(context),
                    const SizedBox(height: 24),

                    SectionHeader(title: AppLocalizations.of(context)!.developerOptions),
                    DeveloperOptionsWidget(onImportSuccess: _handleImportSuccess),
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.brush_outlined, color: Theme.of(context).colorScheme.primary, size: 20),
              const SizedBox(width: 8),
              Text(AppLocalizations.of(context)!.themeLabel, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          AppSegmentedControl<AppThemeVariant>(
            segments: const [
              (value: AppThemeVariant.etherealLedger, label: 'Ethereal', icon: Icons.auto_awesome),
              (value: AppThemeVariant.obsidian, label: 'Obsidian', icon: Icons.dark_mode),
              (value: AppThemeVariant.monochromeGlyph, label: 'Glyph', icon: Icons.contrast),
            ],
            selected: ThemeController().variant,
            onChanged: (v) async {
              await ThemeController().setVariant(v);
              if (mounted) setState(() {});
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationListenerCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(AppLocalizations.of(context)!.notificationListenerPermission, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              subtitle: Text(
                _notificationPermissionGranted
                    ? AppLocalizations.of(context)!.notificationListenerActive
                    : AppLocalizations.of(context)!.notificationListenerInactive,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              value: _notificationListenerEnabled,
              onChanged: _toggleNotificationListener,
              secondary: Icon(
                _notificationListenerEnabled ? Icons.notifications_active : Icons.notifications_off_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            if (_notificationListenerEnabled && !_notificationPermissionGranted) ...[
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  // Opens system settings and gracefully closes the app
                  NotificationCaptureService().openNotificationSettingsAndFinish();
                },
                icon: const Icon(Icons.settings),
                label: Text(AppLocalizations.of(context)!.notificationListenerGrantPermission),
              ),
            ],
            if (_notificationListenerEnabled) ...[
              const Divider(height: 24),
              Row(
                children: [
                  Icon(
                    Icons.apps,
                    color: Theme.of(context).colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context)!.allowedApps,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _showAddAppPicker,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(AppLocalizations.of(context)!.add),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.of(context)!.allowedAppsDescription,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              if (_allowedApps.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(80),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.noAllowedApps,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _allowedApps.map((pkg) {
                    final name = _allowedAppNames[pkg] ?? pkg;
                    final icon = _allowedAppIcons[pkg];
                    return Chip(
                      avatar: icon != null
                          ? CircleAvatar(
                              backgroundImage: MemoryImage(icon),
                              radius: 12,
                            )
                          : const Icon(Icons.apps, size: 16),
                      label: Text(name),
                      onDeleted: () => _removeAllowedApp(pkg),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      deleteButtonTooltipMessage: AppLocalizations.of(context)!.remove,
                    );
                  }).toList(),
                ),
              const Divider(height: 32),
              Row(
                children: [
                  Icon(
                    Icons.credit_card,
                    color: Theme.of(context).colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context)!.allowedAppsCredit,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _showAddAppPickerCredit,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(AppLocalizations.of(context)!.add),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.of(context)!.allowedAppsCreditDescription,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.notifications_off_outlined),
                title: Text(AppLocalizations.of(context)!.creditCardStopSearching),
                subtitle: Text(
                  AppLocalizations.of(context)!.creditCardStopSearchingDescription,
                ),
                value: _creditCapturePaused,
                onChanged: (value) async {
                  setState(() => _creditCapturePaused = value);
                  await NotificationCaptureService().setCreditCapturePaused(value);
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.event_busy_outlined),
                title: Text(AppLocalizations.of(context)!.creditCardPauseWeeklySummary),
                subtitle: Text(
                  AppLocalizations.of(context)!.creditCardPauseWeeklySummaryDescription,
                ),
                value: _weeklySummaryPaused,
                onChanged: (value) async {
                  setState(() => _weeklySummaryPaused = value);
                  await BackgroundTaskService().setWeeklySummaryPaused(value);
                },
              ),
              const SizedBox(height: 12),
              if (_allowedAppsCredit.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(80),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.noAllowedApps,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _allowedAppsCredit.map((pkg) {
                    final name = _allowedAppNames[pkg] ?? pkg;
                    final icon = _allowedAppIcons[pkg];
                    return Chip(
                      avatar: icon != null
                          ? CircleAvatar(
                              backgroundImage: MemoryImage(icon),
                              radius: 12,
                            )
                          : const Icon(Icons.apps, size: 16),
                      label: Text(name),
                      onDeleted: () => _removeAllowedAppCredit(pkg),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      deleteButtonTooltipMessage: AppLocalizations.of(context)!.remove,
                    );
                  }).toList(),
                ),
            ],
          ],
        ),
    );
  }

  Widget _buildClassificationCard(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final learnedCount = ClassificationService().learnedCount;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.model_training_outlined, color: Theme.of(context).colorScheme.primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  localizations.autoClassificationSection,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            localizations.autoClassificationDescription,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            localizations.learnedCorrectionsCount(learnedCount),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: learnedCount == 0
                  ? null
                  : () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LearnedRulesScreen(),
                        ),
                      );
                      if (mounted) setState(() {});
                    },
              icon: const Icon(Icons.list_alt_outlined),
              label: Text(localizations.viewLearnedRules),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: learnedCount == 0 ? null : _clearLearnedClassificationData,
              icon: const Icon(Icons.delete_sweep_outlined),
              label: Text(localizations.clearLearnedData),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
                side: BorderSide(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(
              children: [
                Icon(Icons.currency_exchange, color: Theme.of(context).colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.currency, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _currentCurrency,
              decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: Icon(Icons.attach_money, color: Theme.of(context).colorScheme.primary)),
              items: ['€', '\$', '£', '¥', 'CHF', 'COP'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) { if (v != null) _saveCurrency(v); },
            ),
          ],
        ),
    );
  }

  Widget _buildLogoCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(
              children: [
                Icon(Icons.image_outlined, color: Theme.of(context).colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.logoPersonalization, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildLogoOption(context, isPng: true, isSelected: !_isSvg, onTap: () { setState(() => _isSvg = false); _saveLogo(); })),
                const SizedBox(width: 16),
                Expanded(child: _buildLogoOption(context, isPng: false, isSelected: _isSvg, onTap: () { setState(() => _isSvg = true); _saveLogo(); })),
              ],
            ),
            if (_isSvg) ...[
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.color_lens_outlined, color: Theme.of(context).colorScheme.primary, size: 18),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.svgColorLabel, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  GestureDetector(
                    onTap: _showColorPicker,
                    child: CircleAvatar(radius: 16, backgroundColor: Color.fromARGB(255, _r, _g, _b), child: Icon(Icons.edit, size: 16, color: _getContrastColor(Color.fromARGB(255, _r, _g, _b)))),
                  ),
                ],
              ),
            ],
          ],
        ),
    );
  }

  Widget _buildLogoOption(BuildContext context, {required bool isPng, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline.withAlpha(100), width: isSelected ? 2 : 1), color: isSelected ? Theme.of(context).colorScheme.primary.withAlpha(25) : Theme.of(context).colorScheme.surface),
        child: Column(
          children: [
            SizedBox(height: 40, child: isPng ? Image.asset('assets/logo.png') : SvgPicture.asset('assets/logo.svg', colorFilter: ColorFilter.mode(Color.fromARGB(255, _r, _g, _b), BlendMode.srcIn))),
            const SizedBox(height: 8),
            Text(isPng ? 'PNG' : 'SVG', style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Theme.of(context).colorScheme.primary : null)),
          ],
        ),
      ),
    );
  }

  void _showColorPicker() {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.selectColor),
        content: SingleChildScrollView(child: ColorPicker(pickerColor: Color.fromARGB(255, _r, _g, _b), onColorChanged: (c) => setState(() { _r = c.red; _g = c.green; _b = c.blue; }), enableAlpha: false)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocalizations.of(context)!.cancel)),
          ElevatedButton(onPressed: () { _saveAvatarColor(_r, _g, _b); Navigator.pop(context); }, child: Text(AppLocalizations.of(context)!.apply)),
        ],
      ),
    );
  }

  Color _getContrastColor(Color color) => (0.299 * color.red + 0.587 * color.green + 0.114 * color.blue) / 255 > 0.5 ? Colors.black : Colors.white;

  Widget _buildBackgroundImageCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(children: [Icon(Icons.wallpaper_outlined, color: Theme.of(context).colorScheme.primary, size: 20), const SizedBox(width: 8), Text(AppLocalizations.of(context)!.backgroundImage, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600))]),
            const SizedBox(height: 16),
            if (_backgroundImagePath != null && _backgroundImagePath!.isNotEmpty) ...[ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(_backgroundImagePath!), height: 100, width: double.infinity, fit: BoxFit.cover)), const SizedBox(height: 12)],
            Row(
              children: [
                Expanded(child: ElevatedButton.icon(onPressed: _selectBackgroundImage, icon: const Icon(Icons.photo_library), label: Text(AppLocalizations.of(context)!.selectImage))),
                if (_backgroundImagePath != null && _backgroundImagePath!.isNotEmpty) ...[const SizedBox(width: 8), IconButton(onPressed: _removeBackgroundImage, icon: const Icon(Icons.delete), color: Theme.of(context).colorScheme.error)],
              ],
            ),
          ],
        ),
    );
  }

  Widget _buildBottomNavCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(children: [Icon(Icons.navigation_outlined, color: Theme.of(context).colorScheme.primary, size: 20), const SizedBox(width: 8), Text(AppLocalizations.of(context)!.navigationStyle, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600))]),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildNavOption(context, isOpaque: false, isSelected: !_isOpaqueBottomNav, onTap: () => _saveBottomNavStyle(false))),
                const SizedBox(width: 16),
                Expanded(child: _buildNavOption(context, isOpaque: true, isSelected: _isOpaqueBottomNav, onTap: () => _saveBottomNavStyle(true))),
              ],
            ),
          ],
        ),
    );
  }

  Widget _buildNavOption(BuildContext context, {required bool isOpaque, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline.withAlpha(100), width: isSelected ? 2 : 1)),
        child: Text(isOpaque ? 'Opaca' : 'Transparente', textAlign: TextAlign.center, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Theme.of(context).colorScheme.primary : null)),
      ),
    );
  }

  Widget _buildLanguageCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(children: [Icon(Icons.language, color: Theme.of(context).colorScheme.primary, size: 20), const SizedBox(width: 8), Text(AppLocalizations.of(context)!.language, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600))]),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedLanguage,
              decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: const Icon(Icons.translate)),
              items: [
                DropdownMenuItem(value: 'system', child: Text(AppLocalizations.of(context)!.systemLanguage)),
                DropdownMenuItem(value: 'es', child: Text(AppLocalizations.of(context)!.spanish)),
                DropdownMenuItem(value: 'en', child: Text(AppLocalizations.of(context)!.english)),
              ],
              onChanged: (v) { if (v != null) { setState(() => _selectedLanguage = v); _saveLanguageSetting(v); } },
            ),
          ],
        ),
    );
  }

  Widget _buildPairingCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(children: [Icon(Icons.link, color: Theme.of(context).colorScheme.primary, size: 20), const SizedBox(width: 8), Text('Vincular dispositivo', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600))]),
            const SizedBox(height: 16),
            Text('Permite enviar movimientos de tarjeta de crédito a otro dispositivo mediante conexión P2P local.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const DevicePairingScreen()));
                },
                icon: const Icon(Icons.bluetooth_connected),
                label: const Text('Vincular dispositivo'),
              ),
            ),
          ],
        ),
    );
  }

  Widget _buildAccountCard(BuildContext context) {
    final user = LoginService().currentUser;
    return GlassCard(
      child: _isLoggedIn && user != null
          ? Column(
              children: [
                ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundImage: NetworkImage(user.photoUrl ?? '')), title: Text(user.displayName ?? '', style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(user.email)),
                const SizedBox(height: 12),
                ElevatedButton.icon(onPressed: _handleLogout, icon: const Icon(Icons.logout), label: Text(AppLocalizations.of(context)!.logout), style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.errorContainer, foregroundColor: Theme.of(context).colorScheme.onErrorContainer)),
              ],
            )
          : Center(child: ElevatedButton.icon(onPressed: _handleLogin, icon: const Icon(Icons.login), label: Text(AppLocalizations.of(context)!.login))),
    );
  }
}

class _InstalledAppsPicker extends StatefulWidget {
  final Set<String> alreadyAllowed;

  const _InstalledAppsPicker({required this.alreadyAllowed});

  @override
  State<_InstalledAppsPicker> createState() => _InstalledAppsPickerState();
}

class _InstalledAppsPickerState extends State<_InstalledAppsPicker> {
  List<Map<String, String>> _apps = [];
  final Map<String, Uint8List> _icons = {};
  String _searchQuery = '';
  bool _isLoading = true;

  static const List<Map<String, String>> _preconfiguredApps = [
    {'appName': 'BBVA', 'packageName': 'com.bbva.net'},
    {'appName': 'Banco Santander', 'packageName': 'es.bancosantander.apps'},
    {'appName': 'CaixaBank', 'packageName': 'es.lacaixa.android.and'},
    {'appName': 'Banc Sabadell', 'packageName': 'com.bancsabadell.bsmobile'},
    {'appName': 'ING', 'packageName': 'es.ing.direct'},
    {'appName': 'Revolut', 'packageName': 'revolut.android'},
    {'appName': 'N26', 'packageName': 'com.n26.android'},
    {'appName': 'PayPal', 'packageName': 'com.paypal.android.p2pmobile'},
    {'appName': 'Google Wallet', 'packageName': 'com.google.android.apps.walletnfcrel'},
    {'appName': 'Bizum', 'packageName': 'es.bizum.app'},
    {'appName': 'Unicaja', 'packageName': 'com.unicaja.movil'},
    {'appName': 'Openbank', 'packageName': 'es.openbank.mobile'},
    {'appName': 'Ibercaja', 'packageName': 'com.ibercaja.ibercajamovil'},
    {'appName': 'Kutxabank', 'packageName': 'es.kutxabank.mobile'},
  ];

  @override
  void initState() {
    super.initState();
    _loadApps();
  }

  Future<void> _loadApps() async {
    final service = NotificationCaptureService();
    final apps = await service.getInstalledApps();
    if (!mounted) return;
    final filtered = apps
        .where((a) => !widget.alreadyAllowed.contains(a['packageName']))
        .toList();
    setState(() {
      _apps = filtered;
      _isLoading = false;
    });

    final allPkgs = <String>{
      ..._preconfiguredApps.map((e) => e['packageName']!),
      ...filtered.map((e) => e['packageName']!),
    }.toList();
    _loadIcons(allPkgs);
  }

  Future<void> _loadIcons(List<String> packageNames) async {
    final service = NotificationCaptureService();
    for (final pkg in packageNames) {
      try {
        final icon = await service.getAppIcon(pkg);
        if (mounted && icon != null) {
          setState(() => _icons[pkg] = icon);
        }
      } catch (_) {}
    }
  }

  List<Map<String, String>> get _filteredPreconfigured {
    final preconfiguredUnallowed = _preconfiguredApps
        .where((a) => !widget.alreadyAllowed.contains(a['packageName']))
        .toList();
    if (_searchQuery.isEmpty) return preconfiguredUnallowed;
    final q = _searchQuery.toLowerCase();
    return preconfiguredUnallowed.where((a) {
      final name = (a['appName'] ?? '').toLowerCase();
      final pkg = (a['packageName'] ?? '').toLowerCase();
      return name.contains(q) || pkg.contains(q);
    }).toList();
  }

  List<Map<String, String>> get _filteredSystem {
    final preconfiguredPkgs = _preconfiguredApps.map((e) => e['packageName']).toSet();
    final systemApps = _apps.where((a) => !preconfiguredPkgs.contains(a['packageName'])).toList();

    if (_searchQuery.isEmpty) return systemApps;
    final q = _searchQuery.toLowerCase();
    return systemApps.where((a) {
      final name = (a['appName'] ?? '').toLowerCase();
      final pkg = (a['packageName'] ?? '').toLowerCase();
      return name.contains(q) || pkg.contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
      child: SizedBox(
        height: mediaQuery.size.height * 0.75,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withAlpha(80),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.add_circle_outline, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      localizations.addAllowedApp,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  hintText: localizations.searchApps,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  isDense: true,
                ),
                onChanged: (value) => setState(() => _searchQuery = value),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withAlpha(150),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 18, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Nota: Debido a restricciones de Google Play, solo se muestran apps preconfiguradas o aquellas de las que ya se haya recibido al menos una notificación.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      children: [
                        if (_filteredPreconfigured.isNotEmpty) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            child: Text(
                              'Apps Preconfiguradas (Bancos y Pagos)',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 100,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: _filteredPreconfigured.length,
                              itemBuilder: (context, index) {
                                final app = _filteredPreconfigured[index];
                                final packageName = app['packageName']!;
                                final appName = app['appName']!;
                                final icon = _icons[packageName];
                                return Container(
                                  width: 85,
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  child: InkWell(
                                    onTap: () => Navigator.pop(context, packageName),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          icon != null
                                              ? CircleAvatar(
                                                  backgroundImage: MemoryImage(icon),
                                                  radius: 24,
                                                )
                                              : CircleAvatar(
                                                  radius: 24,
                                                  child: const Icon(Icons.account_balance, size: 24),
                                                ),
                                          const SizedBox(height: 6),
                                          Text(
                                            appName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const Divider(height: 24),
                        ],
                        if (_filteredSystem.isNotEmpty) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            child: Text(
                              'Otras Apps del Dispositivo',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                          ..._filteredSystem.map((app) {
                            final packageName = app['packageName']!;
                            final appName = app['appName']!;
                            final icon = _icons[packageName];
                            return ListTile(
                              leading: icon != null
                                  ? CircleAvatar(
                                      backgroundImage: MemoryImage(icon),
                                      radius: 18,
                                    )
                                  : CircleAvatar(
                                      radius: 18,
                                      child: Icon(
                                        Icons.apps,
                                        color: theme.colorScheme.onSurfaceVariant,
                                        size: 20,
                                      ),
                                    ),
                              title: Text(appName),
                              subtitle: Text(
                                packageName,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              trailing: const Icon(Icons.add),
                              onTap: () => Navigator.pop(context, packageName),
                            );
                          }),
                        ],
                        if (_filteredPreconfigured.isEmpty && _filteredSystem.isEmpty)
                          const Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(
                              child: Text('No se encontraron aplicaciones.'),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
