import 'package:flutter/material.dart';
import 'app_strings.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String _t(String key) => AppStrings.get(key, locale.languageCode);

  // General
  String get hello => _t('hello');
  String get loading => _t('loading');
  String get user => _t('user');
  String get save => _t('save');
  String get cancel => _t('cancel');
  String get delete => _t('delete');
  String get deleting => _t('deleting');
  String get saving => _t('saving');
  String get retry => _t('retry');
  String get search => _t('search');
  String get results => _t('results');
  String get filter => _t('filter');
  String get all => _t('all');

  // Welcome
  String get welcomeTitle => _t('welcomeTitle');
  String get welcomeSubtitle => _t('welcomeSubtitle');
  String get letsStart => _t('letsStart');

  // Login
  String get login => _t('login');
  String get username => _t('username');
  String get password => _t('password');
  String get dontHaveAccount => _t('dontHaveAccount');
  String get register => _t('register');
  String get pleaseEnterUsernameAndPassword => _t('pleaseEnterUsernameAndPassword');

  // Register
  String get confirmPassword => _t('confirmPassword');
  String get alreadyHaveAccount => _t('alreadyHaveAccount');
  String get pleaseFillAllFields => _t('pleaseFillAllFields');
  String get passwordsDoNotMatch => _t('passwordsDoNotMatch');
  String get pickImage => _t('pickImage');

  // Home
  String get tasks => _t('tasks');
  String get noTasksYet => _t('noTasksYet');
  String get todayTasksAlmostDone => _t('todayTasksAlmostDone');
  String get viewTasks => _t('viewTasks');
  String get couldntLoadTasks => _t('couldntLoadTasks');
  String get inProgress => _t('inProgress');

  // Profile
  String get profile => _t('profile');
  String get changePassword => _t('changePassword');
  String get settings => _t('settings');
  String get updateProfile => _t('updateProfile');
  String get profileSaved => _t('profileSaved');

  // Change Password
  String get oldPassword => _t('oldPassword');
  String get newPassword => _t('newPassword');
  String get passwordSaved => _t('passwordSaved');

  // Settings
  String get language => _t('language');
  String get account => _t('account');
  String get logOut => _t('logOut');

  // Tasks
  String get addTask => _t('addTask');
  String get editTask => _t('editTask');
  String get title => _t('title');
  String get description => _t('description');
  String get group => _t('group');
  String get endTime => _t('endTime');
  String get home => _t('home');
  String get personal => _t('personal');
  String get work => _t('work');
  String get pleaseEnterTaskTitle => _t('pleaseEnterTaskTitle');
  String get noDescription => _t('noDescription');
  String get markAsDone => _t('markAsDone');
  String get update => _t('update');
  String get taskName => _t('taskName');
  String get deleteTask => _t('deleteTask');
  String get actionCannotBeUndone => _t('actionCannotBeUndone');
  String get cantUpdateWithoutId => _t('cantUpdateWithoutId');
  String get cantDeleteWithoutId => _t('cantDeleteWithoutId');
  String get notSupportedYet => _t('notSupportedYet');
  String get believeInYou => _t('believeInYou');
  String get done => _t('done');
  String get congratulations => _t('congratulations');
  String get missed => _t('missed');
  String get date => _t('date');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
