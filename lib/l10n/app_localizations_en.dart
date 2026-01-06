// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Calorie Counter';

  @override
  String get signIn => 'Sign In';

  @override
  String get signUp => 'Sign Up';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get name => 'Name';

  @override
  String get description => 'Description';

  @override
  String get calories => 'Calories';

  @override
  String get quantity => 'Quantity';

  @override
  String get mealType => 'Meal Type';

  @override
  String get breakfast => 'Breakfast';

  @override
  String get lunch => 'Lunch';

  @override
  String get dinner => 'Dinner';

  @override
  String get snack => 'Snack';

  @override
  String get other => 'Other';

  @override
  String get addFood => 'Add Food';

  @override
  String get editFood => 'Edit Food';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get search => 'Search';

  @override
  String get totalCalories => 'Total Calories';

  @override
  String get entries => 'entries';

  @override
  String get logout => 'Logout';

  @override
  String get export => 'Export';

  @override
  String get import => 'Import';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get newFoodEntry => 'New food entry';

  @override
  String get editFoodEntry => 'Edit food entry';

  @override
  String get caloriesPerServing => 'Calories per serving';

  @override
  String get quantityServings => 'Quantity (servings)';

  @override
  String get noEntries => 'No food entries yet';

  @override
  String get addYourFirstFood => 'Add your first food entry to get started!';

  @override
  String get searchByNameOrDescription => 'Search by name or description...';

  @override
  String get language => 'Language';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get createAccount => 'Create account';

  @override
  String get signUpToStart => 'Sign up to start tracking your meals';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get signInToTrack => 'Sign in to track your daily calories';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get creatingAccount => 'Creating account...';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get pleaseEnterEmail => 'Please enter your email';

  @override
  String get pleaseEnterValidEmail => 'Please enter a valid email';

  @override
  String get pleaseEnterPassword => 'Please enter your password';

  @override
  String get passwordMustBe6Chars => 'Password must be at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get failedToCreateAccount =>
      'Failed to create account. Try a different email.';

  @override
  String get failedToSignIn =>
      'Failed to sign in. Please check your email and password.';

  @override
  String get exportEntries => 'Export entries';

  @override
  String get importEntries => 'Import entries';

  @override
  String get foodEntries => 'Food entries';

  @override
  String get noEntriesYet => 'No entries yet';

  @override
  String get tapToAddFirst => 'Tap + to add your first food entry';

  @override
  String get todaysTotal => 'Today\'s total';

  @override
  String get pleaseSignIn => 'Please sign in to start tracking calories.';

  @override
  String get switchToEnglish => 'Switch to English';

  @override
  String get switchToArabic => 'Switch to Arabic';

  @override
  String get switchToLightMode => 'Switch to light mode';

  @override
  String get switchToDarkMode => 'Switch to dark mode';

  @override
  String get searchUsdaDatabase => 'Search USDA database';

  @override
  String get authenticationError =>
      'Authentication error. Please sign in again.';

  @override
  String importEntriesQuestion(int count) {
    return 'Import $count entries? This will add them to your current entries.';
  }

  @override
  String get pleaseEnterFoodName => 'Please enter a food name';

  @override
  String get foodEntryAddedSuccessfully => 'Food entry added successfully!';

  @override
  String get failedToAddEntry => 'Failed to add entry';

  @override
  String get deleteEntry => 'Delete entry?';

  @override
  String get entryDeletedSuccessfully => 'Entry deleted successfully';

  @override
  String get failedToDelete => 'Failed to delete';

  @override
  String areYouSureDelete(String name) {
    return 'Are you sure you want to delete \"$name\"? This action cannot be undone.';
  }

  @override
  String get addAnother => 'Add Another';

  @override
  String get saving => 'Saving...';

  @override
  String get kcal => 'kcal';

  @override
  String get entry => 'entry';

  @override
  String get serving => 'serving';

  @override
  String get servings => 'servings';

  @override
  String get brand => 'Brand';

  @override
  String get entryUpdatedSuccessfully => 'Entry updated successfully!';

  @override
  String get all => 'All';
}
