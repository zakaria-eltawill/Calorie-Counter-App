// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'عداد السعرات';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get name => 'الاسم';

  @override
  String get description => 'الوصف';

  @override
  String get calories => 'السعرات الحرارية';

  @override
  String get quantity => 'الكمية';

  @override
  String get mealType => 'نوع الوجبة';

  @override
  String get breakfast => 'الإفطار';

  @override
  String get lunch => 'الغداء';

  @override
  String get dinner => 'العشاء';

  @override
  String get snack => 'وجبة خفيفة';

  @override
  String get other => 'أخرى';

  @override
  String get addFood => 'إضافة طعام';

  @override
  String get editFood => 'تعديل طعام';

  @override
  String get delete => 'حذف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get search => 'بحث';

  @override
  String get totalCalories => 'إجمالي السعرات';

  @override
  String get entries => 'إدخالات';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get export => 'تصدير';

  @override
  String get import => 'استيراد';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get newFoodEntry => 'إدخال طعام جديد';

  @override
  String get editFoodEntry => 'تعديل إدخال طعام';

  @override
  String get caloriesPerServing => 'السعرات لكل حصة';

  @override
  String get quantityServings => 'الكمية (حصص)';

  @override
  String get noEntries => 'لا توجد إدخالات طعام بعد';

  @override
  String get addYourFirstFood => 'أضف أول إدخال طعام للبدء!';

  @override
  String get searchByNameOrDescription => 'ابحث بالاسم أو الوصف...';

  @override
  String get language => 'اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get signUpToStart => 'سجل للبدء في تتبع وجباتك';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get signInToTrack => 'سجل الدخول لتتبع السعرات الحرارية اليومية';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get alreadyHaveAccount => 'هل لديك حساب بالفعل؟';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get creatingAccount => 'جاري إنشاء الحساب...';

  @override
  String get signingIn => 'جاري تسجيل الدخول...';

  @override
  String get pleaseEnterEmail => 'الرجاء إدخال بريدك الإلكتروني';

  @override
  String get pleaseEnterValidEmail => 'الرجاء إدخال بريد إلكتروني صحيح';

  @override
  String get pleaseEnterPassword => 'الرجاء إدخال كلمة المرور';

  @override
  String get passwordMustBe6Chars => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get failedToCreateAccount =>
      'فشل إنشاء الحساب. جرب بريد إلكتروني آخر.';

  @override
  String get failedToSignIn =>
      'فشل تسجيل الدخول. يرجى التحقق من البريد الإلكتروني وكلمة المرور.';

  @override
  String get exportEntries => 'تصدير الإدخالات';

  @override
  String get importEntries => 'استيراد الإدخالات';

  @override
  String get foodEntries => 'إدخالات الطعام';

  @override
  String get noEntriesYet => 'لا توجد إدخالات بعد';

  @override
  String get tapToAddFirst => 'اضغط + لإضافة أول إدخال طعام';

  @override
  String get todaysTotal => 'إجمالي اليوم';

  @override
  String get pleaseSignIn =>
      'الرجاء تسجيل الدخول للبدء في تتبع السعرات الحرارية.';

  @override
  String get switchToEnglish => 'التبديل إلى الإنجليزية';

  @override
  String get switchToArabic => 'التبديل إلى العربية';

  @override
  String get switchToLightMode => 'التبديل إلى الوضع الفاتح';

  @override
  String get switchToDarkMode => 'التبديل إلى الوضع الداكن';

  @override
  String get searchUsdaDatabase =>
      'البحث في قاعدة بيانات وزارة الزراعة الأمريكية';

  @override
  String get authenticationError =>
      'خطأ في المصادقة. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String importEntriesQuestion(int count) {
    return 'استيراد $count إدخال؟ سيتم إضافتها إلى إدخالاتك الحالية.';
  }

  @override
  String get pleaseEnterFoodName => 'الرجاء إدخال اسم الطعام';

  @override
  String get foodEntryAddedSuccessfully => 'تمت إضافة إدخال الطعام بنجاح!';

  @override
  String get failedToAddEntry => 'فشل إضافة الإدخال';

  @override
  String get deleteEntry => 'حذف الإدخال؟';

  @override
  String get entryDeletedSuccessfully => 'تم حذف الإدخال بنجاح';

  @override
  String get failedToDelete => 'فشل الحذف';

  @override
  String areYouSureDelete(String name) {
    return 'هل أنت متأكد أنك تريد حذف \"$name\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get addAnother => 'إضافة أخرى';

  @override
  String get saving => 'جاري الحفظ...';

  @override
  String get kcal => 'سعرة';

  @override
  String get entry => 'إدخال';

  @override
  String get serving => 'حصة';

  @override
  String get servings => 'حصص';

  @override
  String get brand => 'العلامة التجارية';

  @override
  String get entryUpdatedSuccessfully => 'تم تحديث الإدخال بنجاح!';

  @override
  String get all => 'الكل';
}
