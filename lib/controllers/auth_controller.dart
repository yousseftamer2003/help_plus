import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:help_plus/constants/strings.dart';
import 'package:help_plus/models/role_model.dart';
import 'package:help_plus/models/user_model.dart';
import 'package:http/http.dart' as http;

class AuthController with ChangeNotifier {
  final User _user = User();
  User get user => _user;

  final List<Role> _roles = [];
  List<Role> get roles => _roles;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  int? _userRoleId;

  Future<void> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
    required bool acceptTerms,
  }) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/Authentication/SignUp'),
      );

      request.fields['Name'] = name;
      request.fields['Email'] = email;
      request.fields['PhoneNumber'] = phone;
      request.fields['Password'] = password;
      request.fields['ConfirmPassword'] = confirmPassword;
      request.fields['IsPending'] = 'true';
      request.fields['RoleId'] = _userRoleId?.toString() ?? '2';
      request.fields['AcceptTerms'] = acceptTerms.toString();
      request.fields['ProfileImageUrl'] = '';

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _user.id = data['meta']['userId'];
        _errorMessage = null; // Clear any previous errors
        log('Sign up successful: ${_user.id}');
        notifyListeners();
      } else {
        final data = jsonDecode(response.body);
        log('Error signing up: ${response.body}');
        _errorMessage = data['message'] ?? 'Sign up failed';
        notifyListeners();
        throw Exception(_errorMessage);
      }
    } catch (e) {
      log('Error signing up: $e');
      rethrow;
    }
  }

  Future<void> verifyOtp({required String otp, required String phone}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Authentication/VerifyRegistrationOtp'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'otpCode': otp, 'phone': phone}),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _user.token = data['data'];
        notifyListeners();
        log('OTP verified successfully');
      } else {
        log('Error verifying OTP: ${response.statusCode}');
        log('Error verifying OTP: ${response.body}');
        throw Exception('Failed to verify OTP.');
      }
    } catch (e) {
      log('Error verifying OTP: $e');
      rethrow;
    }
  }

  Future<void> verifyResetPassOtp({
    required String otp,
    required String phone,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Authentication/VerifyResetPasswordOtp'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'otpCode': otp, 'phone': phone}),
      );
      if (response.statusCode == 200) {
        log('Reset password OTP verified successfully');
      } else {
        log('Error verifying reset password OTP: ${response.body}');
        throw Exception('Failed to verify reset password OTP.');
      }
    } catch (e) {
      log('Error verifying reset password OTP: $e');
      rethrow;
    }
  }

  Future<void> resendOtp({required String phone}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Authentication/ResendOtp'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'phone': phone}),
      );
      if (response.statusCode == 200) {
        log('OTP resent successfully');
      } else {
        log('Error resending OTP: ${response.statusCode}');
        throw Exception('Failed to resend OTP.');
      }
    } catch (e) {
      log('Error resending OTP: $e');
      rethrow;
    }
  }

  Future<void> login({required String phone, required String password}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Authentication/SignIn'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'phone': phone, 'password': password}),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _user.token = data['data'];
        _errorMessage = null;
        log('Login successful');
        notifyListeners();
      } else {
        final data = jsonDecode(response.body);
        log('Error logging in: ${response.body}');
        _errorMessage = data['message'] ?? 'Login failed';
        notifyListeners();
        throw Exception(_errorMessage);
      }
    } catch (e) {
      log('Error logging in: $e');
      rethrow;
    }
  }

  Future<void> resetPassRequest({required String phone}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Authentication/ResetPasswordRequest'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'phone': phone}),
      );
      if (response.statusCode == 200) {
        log('Password reset request successful');
      } else {
        log('Error resetting password request: ${response.statusCode}');
        throw Exception('Failed to reset password request.');
      }
    } catch (e) {
      log('Error resetting password request: $e');
      rethrow;
    }
  }

  Future<void> resetPass({
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Authentication/ResetPassword'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'phone': phone,
          'password': password,
          'confirmPassword': confirmPassword,
        }),
      );
      if (response.statusCode == 200) {
        log('Password reset successful');
      } else {
        log('Error resetting password: ${response.statusCode}');
        throw Exception('Failed to reset password.');
      }
    } catch (e) {
      log('Error resetting password: $e');
      rethrow;
    }
  }

  Future<void> getRoles() async {
    log('Getting roles');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/Role/GetList'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        log('Roles fetched successfully');
        final data = jsonDecode(response.body);
        _roles.clear();

        if (data is List) {
          _roles.addAll(data.map((role) => Role.fromJson(role)));
        } else if (data is Map && data['data'] != null) {
          final rolesList = data['data'] as List;
          _roles.addAll(rolesList.map((role) => Role.fromJson(role)));
        } else if (data is Map) {
          _roles.addAll(data.values.map((role) => Role.fromJson(role)));
        }

        _userRoleId = _roles.firstWhere((role) => role.name == 'User').id;
        log('User role ID: $_userRoleId');
        notifyListeners();
      } else {
        log('Error getting roles: ${response.statusCode}');
      }
    } catch (e) {
      log('Error getting roles: $e');
    }
  }
}
