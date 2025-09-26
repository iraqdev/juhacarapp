import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// The current Language
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get language;

  /// The current Language app
  ///
  /// In ar, this message translates to:
  /// **'لغة التطبيق'**
  String get languageapp;

  /// A programmer greeting
  ///
  /// In ar, this message translates to:
  /// **'!مرحبا بالعالم'**
  String get helloWorld;

  /// A welcome message
  ///
  /// In ar, this message translates to:
  /// **'  مرحبا'**
  String get hello;

  /// Forgot password?
  ///
  /// In ar, this message translates to:
  /// **' نسيت كلمة السر '**
  String get forgot;

  /// A We will send you an message
  ///
  /// In ar, this message translates to:
  /// **'سنقوم بارسال لك '**
  String get wewillsendyou;

  /// A One Time Password  message
  ///
  /// In ar, this message translates to:
  /// **' كلمة السر لمرة واحدة '**
  String get onetimepassword;

  /// No description provided for @onthismobilenumber.
  ///
  /// In ar, this message translates to:
  /// **' على هذا الرقم الجوال '**
  String get onthismobilenumber;

  /// A Please enter a phone number message
  ///
  /// In ar, this message translates to:
  /// **'رجاءً ادخل رقم الجوال'**
  String get pleaseenteraphonenumber;

  /// A please enter a email message
  ///
  /// In ar, this message translates to:
  /// **'رجاءً ادخل البريد الالكتروني بشكل صحيح '**
  String get pleaseenteravaildemail;

  /// A please enter a vaild password message
  ///
  /// In ar, this message translates to:
  /// **'رجاءً ادخل كلمة السر '**
  String get pleaseenteravaildpassword;

  /// A Next message
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// A previous message
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get previous;

  /// A I dont Have Account message
  ///
  /// In ar, this message translates to:
  /// **'لا تملك حساب، قم بانشاء حساب'**
  String get idonthaveaccount;

  /// A sign out message
  ///
  /// In ar, this message translates to:
  /// **'تسجيل خروج'**
  String get signout;

  /// A I  Have Account message
  ///
  /// In ar, this message translates to:
  /// **'املك حساب اساساً'**
  String get ihaveaccount;

  /// A siginup message
  ///
  /// In ar, this message translates to:
  /// **'انشاء الحساب'**
  String get siginup;

  /// A login message
  ///
  /// In ar, this message translates to:
  /// **'تسجيل دخول'**
  String get login;

  /// A messageenteropt message
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز التحقق المكون من 6 أرقام المرسل إلى رقمك'**
  String get messageenteropt;

  /// A confirm message
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// A titlew1 message
  ///
  /// In ar, this message translates to:
  /// **'بولمر'**
  String get titlew1;

  /// A titlew2 message
  ///
  /// In ar, this message translates to:
  /// **'بولمر'**
  String get titlewap1;

  /// A bodyw1 message
  ///
  /// In ar, this message translates to:
  /// **'اهلاً وسهلاً بك بتطبيق  '**
  String get bodyw1;

  /// A titlew2 message
  ///
  /// In ar, this message translates to:
  /// **'امان وسهولة'**
  String get titlew2;

  /// A bodyw2 message
  ///
  /// In ar, this message translates to:
  /// **'سيكون لديك مفتاح إلكتروني مشفر يمكنك استخدامه  ....'**
  String get bodyw2;

  /// A titlew3 message
  ///
  /// In ar, this message translates to:
  /// **'استمتع'**
  String get titlew3;

  /// A bodyw3 message
  ///
  /// In ar, this message translates to:
  /// **'تطبيق على جوالك  '**
  String get bodyw3;

  /// overview
  ///
  /// In ar, this message translates to:
  /// **'نظرة عامة '**
  String get overview;

  /// overview
  ///
  /// In ar, this message translates to:
  /// **'انشاء تقارير '**
  String get reportmaker;

  /// overview
  ///
  /// In ar, this message translates to:
  /// **'المشرف '**
  String get admin;

  /// overview
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي '**
  String get profile;

  /// overview
  ///
  /// In ar, this message translates to:
  /// **'مساعدة '**
  String get help;

  /// search
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get search;

  /// انظمة الايزو العالمية
  ///
  /// In ar, this message translates to:
  /// **'انظمة الايزو العالمية'**
  String get isocomplanceindex;

  /// نظام إدارة ضمان الكفاءة (CAMS)
  ///
  /// In ar, this message translates to:
  /// **'نظام إدارة ضمان الكفاءة (CAMS)'**
  String get competencyassurancemanagementsystem;

  /// الموارد البشرية
  ///
  /// In ar, this message translates to:
  /// **'الموارد البشرية'**
  String get humanresources;

  /// الاطار العام للتخطيط الاستراتيجي
  ///
  /// In ar, this message translates to:
  /// **'الاطار العام للتخطيط الاستراتيجي'**
  String get strategicbusinessplanningframework;

  /// البنية التحتية لتكنولوجيا المعلومات (ITIL)
  ///
  /// In ar, this message translates to:
  /// **'البنية التحتية لتكنولوجيا المعلومات (ITIL)'**
  String get informationtechnologyinfrastructurelibrary;

  /// إدارة المنافذ والسيطرة الامنية
  ///
  /// In ar, this message translates to:
  /// **'إدارة المنافذ والسيطرة الامنية'**
  String get securitymanagementandaccesscontrol;

  /// نظام إدارة المعرفة (KnowledgeNow)
  ///
  /// In ar, this message translates to:
  /// **'نظام إدارة المعرفة (YouShare®) '**
  String get knowledgemanagementsystem;

  /// المالية والمحاسبة
  ///
  /// In ar, this message translates to:
  /// **'المالية والمحاسبة'**
  String get financeandaccounting;

  /// إدارة علاقات العملاء
  ///
  /// In ar, this message translates to:
  /// **'إدارة علاقات العملاء'**
  String get customerrelationsmanagement;

  /// ادارة الممتلكات والاصول
  ///
  /// In ar, this message translates to:
  /// **'ادارة الممتلكات والاصول'**
  String get assetsmanagement;

  /// نظام إدارة معلومات المختبرات (LIMS)
  ///
  /// In ar, this message translates to:
  /// **'نظام إدارة معلومات المختبرات (LIMS)'**
  String get laboratoryinformationmanagementsystem;

  /// سلسلة الشراء والتوريد
  ///
  /// In ar, this message translates to:
  /// **'سلسلة الشراء والتوريد'**
  String get purchasingandsupplychain;

  /// الإنتاج والعمليات
  ///
  /// In ar, this message translates to:
  /// **'الإنتاج والعمليات'**
  String get productionandoperations;

  /// برنامج بلو ويف
  ///
  /// In ar, this message translates to:
  /// **'نظام تحديد المركبات (بلو ويف)'**
  String get bluewave;

  /// توجيه الخرائط الداخلية
  ///
  /// In ar, this message translates to:
  /// **'توجيه الخرائط الداخلية'**
  String get indoormaps;

  /// نظام تشفير الرسائل والوثائق (مايكرو كود)
  ///
  /// In ar, this message translates to:
  /// **'نظام تشفير الرسائل والوثائق (مايكرو كود)'**
  String get microcode;

  /// اتمتة وادارة اليات العمل
  ///
  /// In ar, this message translates to:
  /// **'اتمتة وادارة اليات العمل'**
  String get processmanagementframework;

  /// تقرير عدم المطابقة
  ///
  /// In ar, this message translates to:
  /// **'تقرير عدم المطابقة'**
  String get nonconformancereport;

  /// الشكاوى - الاقتراحات والتحسينات - السجل
  ///
  /// In ar, this message translates to:
  /// **'الشكاوى - الاقتراحات والتحسينات - السجل'**
  String get complaintssuggestionsandimprovementsLog;

  /// مؤشر إدارة المخاطر
  ///
  /// In ar, this message translates to:
  /// **'مؤشر إدارة المخاطر'**
  String get riskmanagementindex;

  /// تقارير التدقيق
  ///
  /// In ar, this message translates to:
  /// **'تقارير التدقيق'**
  String get auditreports;

  /// الهياكل التنظيمية
  ///
  /// In ar, this message translates to:
  /// **'الهياكل التنظيمية'**
  String get organizationchart;

  /// التوظيف والتوظيف
  ///
  /// In ar, this message translates to:
  /// **'التوظيف والتوظيف'**
  String get recruitmentandhiring;

  /// النشرة الإخبارية
  ///
  /// In ar, this message translates to:
  /// **'النشرة الإخبارية'**
  String get newsletter;

  /// فهرس القائمة الرئيسية
  ///
  /// In ar, this message translates to:
  /// **'فهرس القائمة الرئيسية'**
  String get masterlistindex;

  /// التحكم في المستندات والبيانات
  ///
  /// In ar, this message translates to:
  /// **'التحكم في المستندات والبيانات'**
  String get documentanddataControl;

  /// فهرس تعليمات العمل
  ///
  /// In ar, this message translates to:
  /// **'فهرس تعليمات العمل'**
  String get workinstructionsindex;

  /// ترخيص النظام والتغيير
  ///
  /// In ar, this message translates to:
  /// **'ترخيص النظام والتغيير'**
  String get systemauthorizationandchange;

  /// سجلات مراجعة الإدارة
  ///
  /// In ar, this message translates to:
  /// **'سجلات مراجعة الإدارة'**
  String get managementreviewrecords;

  /// جدول مراجعة الإدارة
  ///
  /// In ar, this message translates to:
  /// **'جدول مراجعة الإدارة'**
  String get managementreviewschedule;

  /// دقائق الاجتماع
  ///
  /// In ar, this message translates to:
  /// **'دقائق الاجتماع'**
  String get minutesofmeeting;

  /// سياسة الجودة
  ///
  /// In ar, this message translates to:
  /// **'سياسة الجودة'**
  String get qualitypolicy;

  /// كتيب الجودة
  ///
  /// In ar, this message translates to:
  /// **'كتيب الجودة'**
  String get qualitymanual;

  /// مؤشر تقييم المخاطر
  ///
  /// In ar, this message translates to:
  /// **'مؤشر تقييم المخاطر'**
  String get riskassessmentindex;

  /// استطلاعات الرأي ومؤشر رضا العملاء
  ///
  /// In ar, this message translates to:
  /// **'استطلاعات الرأي ومؤشر رضا العملاء'**
  String get surveysandcustomersatisfactionindex;

  /// سجلات التعريفي
  ///
  /// In ar, this message translates to:
  /// **'سجلات التعريفي'**
  String get inductionrecords;

  /// الاختصارات والمصطلحات والتعاريف الفنية
  ///
  /// In ar, this message translates to:
  /// **'الاختصارات والمصطلحات والتعاريف الفنية'**
  String get abbreviationsterminologyandTechnicaldefinitions;

  /// الإجراءات التصحيحية
  ///
  /// In ar, this message translates to:
  /// **'الإجراءات التصحيحية'**
  String get correctiveactions;

  /// قوائم الجودة
  ///
  /// In ar, this message translates to:
  /// **'قوائم الجودة'**
  String get qualitychecklists;

  /// لجنة المعدات والمعايرة والتحكم (3 سي)
  ///
  /// In ar, this message translates to:
  /// **'لجنة المعدات والمعايرة والتحكم (3 سي)'**
  String get equipmentcommissioncalibrationcontrol;

  /// مؤشر التدريب والتطوير
  ///
  /// In ar, this message translates to:
  /// **'مؤشر التدريب والتطوير'**
  String get traininganddevelopmentindex;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
