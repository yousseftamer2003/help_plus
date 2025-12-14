// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(int seconds) => "Resend OTP in ${seconds}s";
  static String m1(String error) => "Verification failed: ${error}";
  static String m2(String error) => "Failed to resend OTP: ${error}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "auth_banner_login_features": MessageLookupByLibrary.simpleMessage(
      "Login to see all our features",
    ),
    "auth_create_account": MessageLookupByLibrary.simpleMessage(
      "Create an account",
    ),
    "auth_create_new_password": MessageLookupByLibrary.simpleMessage(
      "Create new password",
    ),
    "auth_enter_phone_get_otp": MessageLookupByLibrary.simpleMessage(
      "Enter the phone number to get OTP",
    ),
    "auth_forgot_password_title": MessageLookupByLibrary.simpleMessage(
      "Forget password?",
    ),
    "auth_reset_your_password": MessageLookupByLibrary.simpleMessage(
      "Reset your password",
    ),
    "auth_welcome_back": MessageLookupByLibrary.simpleMessage("Welcome back"),
    "common_already_have_account": MessageLookupByLibrary.simpleMessage(
      "Already have an account?",
    ),
    "common_dont_have_account": MessageLookupByLibrary.simpleMessage(
      "Don't have an account?",
    ),
    "common_forgot_password": MessageLookupByLibrary.simpleMessage(
      "Forgot password?",
    ),
    "common_get_started": MessageLookupByLibrary.simpleMessage("Get Started"),
    "common_login": MessageLookupByLibrary.simpleMessage("Login"),
    "common_reset_password": MessageLookupByLibrary.simpleMessage(
      "Reset password",
    ),
    "common_reset_password_button": MessageLookupByLibrary.simpleMessage(
      "Reset Password",
    ),
    "common_send": MessageLookupByLibrary.simpleMessage("Send"),
    "common_sign_up": MessageLookupByLibrary.simpleMessage("Sign up"),
    "country_egypt": MessageLookupByLibrary.simpleMessage("Egypt"),
    "country_saudi_arabia": MessageLookupByLibrary.simpleMessage(
      "Saudi Arabia",
    ),
    "country_uae": MessageLookupByLibrary.simpleMessage("UAE"),
    "country_united_kingdom": MessageLookupByLibrary.simpleMessage(
      "United Kingdom",
    ),
    "country_united_states": MessageLookupByLibrary.simpleMessage(
      "United States",
    ),
    "done_account_created_title": MessageLookupByLibrary.simpleMessage(
      "Your account has been created successfully!",
    ),
    "done_discover_app": MessageLookupByLibrary.simpleMessage("Discover your app"),
    "field_confirm_new_password_hint": MessageLookupByLibrary.simpleMessage(
      "Confirm your new password",
    ),
    "field_confirm_password_hint": MessageLookupByLibrary.simpleMessage(
      "Confirm your password",
    ),
    "field_confirm_password_label": MessageLookupByLibrary.simpleMessage(
      "Confirm Password",
    ),
    "field_email_hint": MessageLookupByLibrary.simpleMessage("Enter your email"),
    "field_email_label": MessageLookupByLibrary.simpleMessage("Email"),
    "field_name_hint": MessageLookupByLibrary.simpleMessage("Enter your name"),
    "field_name_label": MessageLookupByLibrary.simpleMessage("Name"),
    "field_new_password_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your new password",
    ),
    "field_new_password_label": MessageLookupByLibrary.simpleMessage(
      "New Password",
    ),
    "field_password_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your password",
    ),
    "field_password_label": MessageLookupByLibrary.simpleMessage("Password"),
    "field_phone_number_hint": MessageLookupByLibrary.simpleMessage(
      "e.g. 1012345678",
    ),
    "field_phone_number_label": MessageLookupByLibrary.simpleMessage(
      "Phone number",
    ),
    "home_todo": MessageLookupByLibrary.simpleMessage("Home Screen (TODO)"),
    "onb_next": MessageLookupByLibrary.simpleMessage("Next"),
    "onb_page1_desc": MessageLookupByLibrary.simpleMessage(
      "Register your products easily and benefit from a world of support services. From reporting issues to requesting repairs and transferring warranties—we\'re here to help.",
    ),
    "onb_page1_title": MessageLookupByLibrary.simpleMessage("Welcome to help+"),
    "onb_page2_desc": MessageLookupByLibrary.simpleMessage(
      "Register your devices fast, submit complaints easily, and transfer your device warranties smoothly. Discover extra services like device tracking and insurance.",
    ),
    "onb_page2_title": MessageLookupByLibrary.simpleMessage(
      "Best all‑in‑one support for your services",
    ),
    "onb_skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "onb_start": MessageLookupByLibrary.simpleMessage("Start using help+"),
    "otp_instruction": MessageLookupByLibrary.simpleMessage(
      "Please enter the OTP code sent to your phone",
    ),
    "otp_invalid": MessageLookupByLibrary.simpleMessage(
      "Invalid OTP code. Please try again.",
    ),
    "otp_resent_success": MessageLookupByLibrary.simpleMessage(
      "OTP code has been resent successfully",
    ),
    "otp_resend": MessageLookupByLibrary.simpleMessage("Resend OTP"),
    "otp_resend_failed": m2,
    "otp_resend_in": m0,
    "otp_title": MessageLookupByLibrary.simpleMessage("Enter OTP code"),
    "otp_verification_failed": m1,
    "password_req_lowercase": MessageLookupByLibrary.simpleMessage(
      "at least 1 lowercase letter",
    ),
    "password_req_min8": MessageLookupByLibrary.simpleMessage(
      "at least 8 characters",
    ),
    "password_req_number": MessageLookupByLibrary.simpleMessage(
      "at least 1 number",
    ),
    "password_req_special": MessageLookupByLibrary.simpleMessage(
      "at least 1 special character",
    ),
    "password_req_uppercase": MessageLookupByLibrary.simpleMessage(
      "at least 1 uppercase letter",
    ),
    "reset_password_success_snackbar": MessageLookupByLibrary.simpleMessage(
      "Password reset successfully!",
    ),
    "tooltip_hide_password": MessageLookupByLibrary.simpleMessage(
      "Hide password",
    ),
    "tooltip_select_country": MessageLookupByLibrary.simpleMessage(
      "Select country",
    ),
    "tooltip_show_password": MessageLookupByLibrary.simpleMessage(
      "Show password",
    ),
    "validation_confirm_password_required": MessageLookupByLibrary.simpleMessage(
      "Confirm password is required",
    ),
    "validation_email_invalid": MessageLookupByLibrary.simpleMessage(
      "Enter a valid email",
    ),
    "validation_email_required": MessageLookupByLibrary.simpleMessage(
      "Email is required",
    ),
    "validation_name_required": MessageLookupByLibrary.simpleMessage(
      "Name is required",
    ),
    "validation_password_lowercase": MessageLookupByLibrary.simpleMessage(
      "Password must include 1 lowercase letter",
    ),
    "validation_password_min6": MessageLookupByLibrary.simpleMessage(
      "Minimum 6 characters",
    ),
    "validation_password_min8": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "validation_password_number": MessageLookupByLibrary.simpleMessage(
      "Password must include 1 number",
    ),
    "validation_password_required": MessageLookupByLibrary.simpleMessage(
      "Password is required",
    ),
    "validation_password_special": MessageLookupByLibrary.simpleMessage(
      "Password must include 1 special character",
    ),
    "validation_password_uppercase": MessageLookupByLibrary.simpleMessage(
      "Password must include 1 uppercase letter",
    ),
    "validation_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "validation_phone_invalid": MessageLookupByLibrary.simpleMessage(
      "Enter a valid phone number",
    ),
    "validation_phone_required": MessageLookupByLibrary.simpleMessage(
      "Phone number is required",
    ),
  };
}
