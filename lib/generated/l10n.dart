// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Welcome to help+`
  String get onb_page1_title {
    return Intl.message(
      'Welcome to help+',
      name: 'onb_page1_title',
      desc: 'Onboarding page 1 title',
      args: [],
    );
  }

  /// `Register your products easily and benefit from a world of support services. From reporting issues to requesting repairs and transferring warranties—we're here to help.`
  String get onb_page1_desc {
    return Intl.message(
      'Register your products easily and benefit from a world of support services. From reporting issues to requesting repairs and transferring warranties—we\'re here to help.',
      name: 'onb_page1_desc',
      desc: 'Onboarding page 1 description',
      args: [],
    );
  }

  /// `Best all‑in‑one support for your services`
  String get onb_page2_title {
    return Intl.message(
      'Best all‑in‑one support for your services',
      name: 'onb_page2_title',
      desc: 'Onboarding page 2 title',
      args: [],
    );
  }

  /// `Register your devices fast, submit complaints easily, and transfer your device warranties smoothly. Discover extra services like device tracking and insurance.`
  String get onb_page2_desc {
    return Intl.message(
      'Register your devices fast, submit complaints easily, and transfer your device warranties smoothly. Discover extra services like device tracking and insurance.',
      name: 'onb_page2_desc',
      desc: 'Onboarding page 2 description',
      args: [],
    );
  }

  /// `Skip`
  String get onb_skip {
    return Intl.message(
      'Skip',
      name: 'onb_skip',
      desc: 'Skip button label on onboarding',
      args: [],
    );
  }

  /// `Next`
  String get onb_next {
    return Intl.message(
      'Next',
      name: 'onb_next',
      desc: 'Next button label on onboarding',
      args: [],
    );
  }

  /// `Start using help+`
  String get onb_start {
    return Intl.message(
      'Start using help+',
      name: 'onb_start',
      desc: 'Start button label on last onboarding page',
      args: [],
    );
  }

  /// `Login to see all our features`
  String get auth_banner_login_features {
    return Intl.message(
      'Login to see all our features',
      name: 'auth_banner_login_features',
      desc: 'Top banner text shown on auth screens',
      args: [],
    );
  }

  /// `Welcome back`
  String get auth_welcome_back {
    return Intl.message(
      'Welcome back',
      name: 'auth_welcome_back',
      desc: 'Login sheet main title',
      args: [],
    );
  }

  /// `Create an account`
  String get auth_create_account {
    return Intl.message(
      'Create an account',
      name: 'auth_create_account',
      desc: 'Signup sheet main title',
      args: [],
    );
  }

  /// `Forget password?`
  String get auth_forgot_password_title {
    return Intl.message(
      'Forget password?',
      name: 'auth_forgot_password_title',
      desc: 'Forget password sheet subtitle',
      args: [],
    );
  }

  /// `Enter the phone number to get OTP`
  String get auth_enter_phone_get_otp {
    return Intl.message(
      'Enter the phone number to get OTP',
      name: 'auth_enter_phone_get_otp',
      desc: 'Forget password page instruction to enter phone',
      args: [],
    );
  }

  /// `Reset your password`
  String get auth_reset_your_password {
    return Intl.message(
      'Reset your password',
      name: 'auth_reset_your_password',
      desc: 'Reset password page banner text',
      args: [],
    );
  }

  /// `Create new password`
  String get auth_create_new_password {
    return Intl.message(
      'Create new password',
      name: 'auth_create_new_password',
      desc: 'Reset password sheet title',
      args: [],
    );
  }

  /// `Please enter the OTP code sent to your phone`
  String get otp_instruction {
    return Intl.message(
      'Please enter the OTP code sent to your phone',
      name: 'otp_instruction',
      desc: 'OTP screen instruction text',
      args: [],
    );
  }

  /// `Enter OTP code`
  String get otp_title {
    return Intl.message(
      'Enter OTP code',
      name: 'otp_title',
      desc: 'OTP screen title',
      args: [],
    );
  }

  /// `Resend OTP`
  String get otp_resend {
    return Intl.message(
      'Resend OTP',
      name: 'otp_resend',
      desc: 'Resend OTP button label',
      args: [],
    );
  }

  /// `Resend OTP in {seconds}s`
  String otp_resend_in(int seconds) {
    return Intl.message(
      'Resend OTP in ${seconds}s',
      name: 'otp_resend_in',
      desc: 'Resend OTP disabled label with countdown',
      args: [seconds],
    );
  }

  /// `Invalid OTP code. Please try again.`
  String get otp_invalid {
    return Intl.message(
      'Invalid OTP code. Please try again.',
      name: 'otp_invalid',
      desc: 'Shown when OTP verification result is invalid',
      args: [],
    );
  }

  /// `Verification failed: {error}`
  String otp_verification_failed(String error) {
    return Intl.message(
      'Verification failed: $error',
      name: 'otp_verification_failed',
      desc: 'Shown when OTP verification throws an error',
      args: [error],
    );
  }

  /// `OTP code has been resent successfully`
  String get otp_resent_success {
    return Intl.message(
      'OTP code has been resent successfully',
      name: 'otp_resent_success',
      desc: 'Shown after resending OTP successfully',
      args: [],
    );
  }

  /// `Failed to resend OTP: {error}`
  String otp_resend_failed(String error) {
    return Intl.message(
      'Failed to resend OTP: $error',
      name: 'otp_resend_failed',
      desc: 'Shown when resending OTP fails',
      args: [error],
    );
  }

  /// `Password reset successfully!`
  String get reset_password_success_snackbar {
    return Intl.message(
      'Password reset successfully!',
      name: 'reset_password_success_snackbar',
      desc: 'Snackbar shown after resetting password successfully',
      args: [],
    );
  }

  /// `Login`
  String get common_login {
    return Intl.message(
      'Login',
      name: 'common_login',
      desc: 'Generic login label',
      args: [],
    );
  }

  /// `Sign up`
  String get common_sign_up {
    return Intl.message(
      'Sign up',
      name: 'common_sign_up',
      desc: 'Generic sign up label',
      args: [],
    );
  }

  /// `Send`
  String get common_send {
    return Intl.message(
      'Send',
      name: 'common_send',
      desc: 'Generic send button label',
      args: [],
    );
  }

  /// `Reset password`
  String get common_reset_password {
    return Intl.message(
      'Reset password',
      name: 'common_reset_password',
      desc: 'Generic reset password label',
      args: [],
    );
  }

  /// `Reset Password`
  String get common_reset_password_button {
    return Intl.message(
      'Reset Password',
      name: 'common_reset_password_button',
      desc: 'Reset password primary button label',
      args: [],
    );
  }

  /// `Forgot password?`
  String get common_forgot_password {
    return Intl.message(
      'Forgot password?',
      name: 'common_forgot_password',
      desc: 'Forgot password button label',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get common_dont_have_account {
    return Intl.message(
      'Don\'t have an account?',
      name: 'common_dont_have_account',
      desc: 'Login footer text',
      args: [],
    );
  }

  /// `Already have an account?`
  String get common_already_have_account {
    return Intl.message(
      'Already have an account?',
      name: 'common_already_have_account',
      desc: 'Signup footer text',
      args: [],
    );
  }

  /// `Get Started`
  String get common_get_started {
    return Intl.message(
      'Get Started',
      name: 'common_get_started',
      desc: 'Get started button label',
      args: [],
    );
  }

  /// `Your account has been created successfully!`
  String get done_account_created_title {
    return Intl.message(
      'Your account has been created successfully!',
      name: 'done_account_created_title',
      desc: 'Done screen title after successful signup',
      args: [],
    );
  }

  /// `Discover your app`
  String get done_discover_app {
    return Intl.message(
      'Discover your app',
      name: 'done_discover_app',
      desc: 'Done screen subtitle',
      args: [],
    );
  }

  /// `Home Screen (TODO)`
  String get home_todo {
    return Intl.message(
      'Home Screen (TODO)',
      name: 'home_todo',
      desc: 'Placeholder home screen title',
      args: [],
    );
  }

  /// `Phone number`
  String get field_phone_number_label {
    return Intl.message(
      'Phone number',
      name: 'field_phone_number_label',
      desc: 'Phone number field label',
      args: [],
    );
  }

  /// `e.g. 1012345678`
  String get field_phone_number_hint {
    return Intl.message(
      'e.g. 1012345678',
      name: 'field_phone_number_hint',
      desc: 'Phone number field hint',
      args: [],
    );
  }

  /// `Name`
  String get field_name_label {
    return Intl.message(
      'Name',
      name: 'field_name_label',
      desc: 'Name field label',
      args: [],
    );
  }

  /// `Enter your name`
  String get field_name_hint {
    return Intl.message(
      'Enter your name',
      name: 'field_name_hint',
      desc: 'Name field hint',
      args: [],
    );
  }

  /// `Email`
  String get field_email_label {
    return Intl.message(
      'Email',
      name: 'field_email_label',
      desc: 'Email field label',
      args: [],
    );
  }

  /// `Enter your email`
  String get field_email_hint {
    return Intl.message(
      'Enter your email',
      name: 'field_email_hint',
      desc: 'Email field hint',
      args: [],
    );
  }

  /// `Password`
  String get field_password_label {
    return Intl.message(
      'Password',
      name: 'field_password_label',
      desc: 'Password field label',
      args: [],
    );
  }

  /// `Enter your password`
  String get field_password_hint {
    return Intl.message(
      'Enter your password',
      name: 'field_password_hint',
      desc: 'Password field hint',
      args: [],
    );
  }

  /// `New Password`
  String get field_new_password_label {
    return Intl.message(
      'New Password',
      name: 'field_new_password_label',
      desc: 'New password field label',
      args: [],
    );
  }

  /// `Enter your new password`
  String get field_new_password_hint {
    return Intl.message(
      'Enter your new password',
      name: 'field_new_password_hint',
      desc: 'New password field hint',
      args: [],
    );
  }

  /// `Confirm Password`
  String get field_confirm_password_label {
    return Intl.message(
      'Confirm Password',
      name: 'field_confirm_password_label',
      desc: 'Confirm password field label',
      args: [],
    );
  }

  /// `Confirm your password`
  String get field_confirm_password_hint {
    return Intl.message(
      'Confirm your password',
      name: 'field_confirm_password_hint',
      desc: 'Confirm password field hint',
      args: [],
    );
  }

  /// `Confirm your new password`
  String get field_confirm_new_password_hint {
    return Intl.message(
      'Confirm your new password',
      name: 'field_confirm_new_password_hint',
      desc: 'Confirm new password field hint',
      args: [],
    );
  }

  /// `Show password`
  String get tooltip_show_password {
    return Intl.message(
      'Show password',
      name: 'tooltip_show_password',
      desc: 'Tooltip for showing password',
      args: [],
    );
  }

  /// `Hide password`
  String get tooltip_hide_password {
    return Intl.message(
      'Hide password',
      name: 'tooltip_hide_password',
      desc: 'Tooltip for hiding password',
      args: [],
    );
  }

  /// `Select country`
  String get tooltip_select_country {
    return Intl.message(
      'Select country',
      name: 'tooltip_select_country',
      desc: 'Tooltip for selecting country in phone field',
      args: [],
    );
  }

  /// `Password is required`
  String get validation_password_required {
    return Intl.message(
      'Password is required',
      name: 'validation_password_required',
      desc: 'Password required validation error',
      args: [],
    );
  }

  /// `Minimum 6 characters`
  String get validation_password_min6 {
    return Intl.message(
      'Minimum 6 characters',
      name: 'validation_password_min6',
      desc: 'Password minimum length validation error',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get validation_password_min8 {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'validation_password_min8',
      desc: 'Strong password min length validation error',
      args: [],
    );
  }

  /// `Password must include 1 uppercase letter`
  String get validation_password_uppercase {
    return Intl.message(
      'Password must include 1 uppercase letter',
      name: 'validation_password_uppercase',
      desc: 'Strong password uppercase requirement validation error',
      args: [],
    );
  }

  /// `Password must include 1 lowercase letter`
  String get validation_password_lowercase {
    return Intl.message(
      'Password must include 1 lowercase letter',
      name: 'validation_password_lowercase',
      desc: 'Strong password lowercase requirement validation error',
      args: [],
    );
  }

  /// `Password must include 1 number`
  String get validation_password_number {
    return Intl.message(
      'Password must include 1 number',
      name: 'validation_password_number',
      desc: 'Strong password number requirement validation error',
      args: [],
    );
  }

  /// `Password must include 1 special character`
  String get validation_password_special {
    return Intl.message(
      'Password must include 1 special character',
      name: 'validation_password_special',
      desc: 'Strong password special character requirement validation error',
      args: [],
    );
  }

  /// `Confirm password is required`
  String get validation_confirm_password_required {
    return Intl.message(
      'Confirm password is required',
      name: 'validation_confirm_password_required',
      desc: 'Confirm password required validation error',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get validation_passwords_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'validation_passwords_not_match',
      desc: 'Passwords mismatch validation error',
      args: [],
    );
  }

  /// `Name is required`
  String get validation_name_required {
    return Intl.message(
      'Name is required',
      name: 'validation_name_required',
      desc: 'Name required validation error',
      args: [],
    );
  }

  /// `Email is required`
  String get validation_email_required {
    return Intl.message(
      'Email is required',
      name: 'validation_email_required',
      desc: 'Email required validation error',
      args: [],
    );
  }

  /// `Enter a valid email`
  String get validation_email_invalid {
    return Intl.message(
      'Enter a valid email',
      name: 'validation_email_invalid',
      desc: 'Email invalid validation error',
      args: [],
    );
  }

  /// `Phone number is required`
  String get validation_phone_required {
    return Intl.message(
      'Phone number is required',
      name: 'validation_phone_required',
      desc: 'Phone required validation error',
      args: [],
    );
  }

  /// `Enter a valid phone number`
  String get validation_phone_invalid {
    return Intl.message(
      'Enter a valid phone number',
      name: 'validation_phone_invalid',
      desc: 'Phone invalid validation error',
      args: [],
    );
  }

  /// `at least 8 characters`
  String get password_req_min8 {
    return Intl.message(
      'at least 8 characters',
      name: 'password_req_min8',
      desc: 'Password requirement short text: min 8',
      args: [],
    );
  }

  /// `at least 1 uppercase letter`
  String get password_req_uppercase {
    return Intl.message(
      'at least 1 uppercase letter',
      name: 'password_req_uppercase',
      desc: 'Password requirement short text: uppercase',
      args: [],
    );
  }

  /// `at least 1 lowercase letter`
  String get password_req_lowercase {
    return Intl.message(
      'at least 1 lowercase letter',
      name: 'password_req_lowercase',
      desc: 'Password requirement short text: lowercase',
      args: [],
    );
  }

  /// `at least 1 number`
  String get password_req_number {
    return Intl.message(
      'at least 1 number',
      name: 'password_req_number',
      desc: 'Password requirement short text: number',
      args: [],
    );
  }

  /// `at least 1 special character`
  String get password_req_special {
    return Intl.message(
      'at least 1 special character',
      name: 'password_req_special',
      desc: 'Password requirement short text: special char',
      args: [],
    );
  }

  /// `Egypt`
  String get country_egypt {
    return Intl.message(
      'Egypt',
      name: 'country_egypt',
      desc: 'Country name: Egypt',
      args: [],
    );
  }

  /// `Saudi Arabia`
  String get country_saudi_arabia {
    return Intl.message(
      'Saudi Arabia',
      name: 'country_saudi_arabia',
      desc: 'Country name: Saudi Arabia',
      args: [],
    );
  }

  /// `UAE`
  String get country_uae {
    return Intl.message(
      'UAE',
      name: 'country_uae',
      desc: 'Country name: UAE',
      args: [],
    );
  }

  /// `United States`
  String get country_united_states {
    return Intl.message(
      'United States',
      name: 'country_united_states',
      desc: 'Country name: United States',
      args: [],
    );
  }

  /// `United Kingdom`
  String get country_united_kingdom {
    return Intl.message(
      'United Kingdom',
      name: 'country_united_kingdom',
      desc: 'Country name: United Kingdom',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
