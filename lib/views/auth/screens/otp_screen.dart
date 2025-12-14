import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:help_plus/controllers/auth_controller.dart';
import 'package:help_plus/generated/l10n.dart';
import 'package:help_plus/views/auth/screens/done_screen.dart';
import 'package:help_plus/views/auth/screens/reset_password_screen.dart';
import 'package:help_plus/views/on_boarding/widgets/language_pill.dart';
import 'package:provider/provider.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.phone,
    this.isPasswordReset = false,
  });
  final String phone;
  final bool isPasswordReset;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _otpLength = 4;
  static const int _resendTimeoutSeconds = 60;

  final List<TextEditingController> _controllers = List.generate(
    _otpLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    _otpLength,
    (_) => FocusNode(),
  );

  Timer? _resendTimer;
  int _remainingSeconds = _resendTimeoutSeconds;
  bool _isLoading = false;
  bool _isResending = false;

  String get _otp => _controllers.map((c) => c.text.trim()).join();

  bool get _canSubmit =>
      !_isLoading &&
      _otp.length == _otpLength &&
      _controllers.every((c) => c.text.trim().isNotEmpty);

  bool get _canResend => _remainingSeconds == 0 && !_isResending;

  @override
  void initState() {
    super.initState();
    for (final c in _controllers) {
      c.addListener(_onOtpChanged);
    }
    _startResendTimer();
  }

  void _startResendTimer() {
    _remainingSeconds = _resendTimeoutSeconds;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _onOtpChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final c in _controllers) {
      c
        ..removeListener(_onOtpChanged)
        ..dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _setDigit(int index, String value) {
    final digit = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digit.isEmpty) return;

    if (digit.length > 1) {
      var i = index;
      for (final ch in digit.split('')) {
        if (i >= _otpLength) break;
        _controllers[i].text = ch;
        i++;
      }
      if (index + digit.length >= _otpLength) {
        FocusScope.of(context).unfocus();
      } else {
        _focusNodes[index + digit.length].requestFocus();
      }
      return;
    }

    _controllers[index].text = digit;
    _controllers[index].selection = TextSelection.fromPosition(
      const TextPosition(offset: 1),
    );

    if (index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    } else {
      FocusScope.of(context).unfocus();
    }
  }

  void _onBackspace(int index) {
    if (_controllers[index].text.isNotEmpty) {
      _controllers[index].clear();
      return;
    }
    if (index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
    }
  }

  Future<void> _onVerifyPressed() async {
    if (!_canSubmit) return;

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
    });

    try {
      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );

      if (widget.isPasswordReset) {
        await authController.verifyResetPassOtp(otp: _otp, phone: widget.phone);

        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResetPasswordScreen(phone: widget.phone),
          ),
        );
      } else {
        await authController.verifyOtp(otp: _otp, phone: widget.phone);

        if (!mounted) return;

        if (authController.user.token != null &&
            authController.user.token!.isNotEmpty) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const DoneScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(S.of(context).otp_invalid),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(S.of(context).otp_verification_failed(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _onResendPressed() async {
    if (!_canResend) return;

    FocusScope.of(context).unfocus();

    setState(() {
      _isResending = true;
    });

    try {
      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );

      await authController.resendOtp(phone: widget.phone);

      if (!mounted) return;

      // Clear OTP fields
      for (final c in _controllers) {
        c.clear();
      }

      _startResendTimer();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(S.of(context).otp_resent_success),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(S.of(context).otp_resend_failed(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewInsetsBottom = MediaQuery.of(context).viewInsets.bottom;
    final s = S.of(context);
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_image.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withValues(alpha: 0.5),
          child: SafeArea(
            bottom: false,
            child: AnimatedPadding(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: EdgeInsets.only(bottom: viewInsetsBottom),
              child: CustomScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Align(
                            alignment: AlignmentDirectional.topStart,
                            child: Row(
                              children: [
                                const LanguagePill(),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Center(
                                      child: Icon(Icons.arrow_forward_ios),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Image.asset(
                          'assets/images/help_icon.png',
                          width: 110,
                          height: 110,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          s.auth_banner_login_features,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: _OtpSheet(
                        controllers: _controllers,
                        focusNodes: _focusNodes,
                        canSubmit: _canSubmit,
                        onDigitChanged: _setDigit,
                        onBackspace: _onBackspace,
                        onVerifyPressed: _onVerifyPressed,
                        onResendPressed: _onResendPressed,
                        isLoading: _isLoading,
                        isResending: _isResending,
                        canResend: _canResend,
                        remainingSeconds: _remainingSeconds,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpSheet extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final bool canSubmit;
  final void Function(int index, String value) onDigitChanged;
  final void Function(int index) onBackspace;
  final VoidCallback onVerifyPressed;
  final VoidCallback onResendPressed;
  final bool isLoading;
  final bool isResending;
  final bool canResend;
  final int remainingSeconds;

  const _OtpSheet({
    required this.controllers,
    required this.focusNodes,
    required this.canSubmit,
    required this.onDigitChanged,
    required this.onBackspace,
    required this.onVerifyPressed,
    required this.onResendPressed,
    required this.isLoading,
    required this.isResending,
    required this.canResend,
    required this.remainingSeconds,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height * 0.46,
        ),
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              s.otp_instruction,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/padlock.png', width: 110, height: 110),
            const SizedBox(height: 8),
            Text(
              s.otp_title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            _OtpFieldsRow(
              controllers: controllers,
              focusNodes: focusNodes,
              onDigitChanged: onDigitChanged,
              onBackspace: onBackspace,
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 60,
              child: ElevatedButton(
                onPressed: canSubmit && !isLoading ? onVerifyPressed : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.black.withValues(alpha: 0.6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(
                        s.common_send,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: canResend && !isResending ? onResendPressed : null,
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF1E5EFF),
                disabledForegroundColor: Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
              child: isResending
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF1E5EFF),
                        ),
                      ),
                    )
                  : Text(
                      canResend
                          ? s.otp_resend
                          : s.otp_resend_in(remainingSeconds),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _OtpFieldsRow extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final void Function(int index, String value) onDigitChanged;
  final void Function(int index) onBackspace;

  const _OtpFieldsRow({
    required this.controllers,
    required this.focusNodes,
    required this.onDigitChanged,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    const boxSize = 56.0;
    const borderRadius = 12.0;

    InputDecoration decorationFor(bool isFocused) {
      return InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: Color(0xFF1E5EFF), width: 1.5),
        ),
      );
    }

    return Row(
      spacing: 20,
      textDirection: TextDirection.ltr,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(controllers.length, (i) {
        return Padding(
          padding: EdgeInsetsDirectional.only(
            end: i == controllers.length - 1 ? 0 : 10,
          ),
          child: SizedBox(
            width: boxSize,
            height: boxSize,
            child: Focus(
              child: AnimatedBuilder(
                animation: focusNodes[i],
                builder: (context, _) {
                  final isFocused = focusNodes[i].hasFocus;
                  return TextField(
                    controller: controllers[i],
                    focusNode: focusNodes[i],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    textInputAction: i == controllers.length - 1
                        ? TextInputAction.done
                        : TextInputAction.next,
                    maxLength: 1,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                    decoration: decorationFor(
                      isFocused,
                    ).copyWith(counterText: ''),
                    onChanged: (v) => onDigitChanged(i, v),
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                  );
                },
              ),
              onKeyEvent: (node, event) {
                if (event is KeyDownEvent &&
                    event.logicalKey == LogicalKeyboardKey.backspace) {
                  onBackspace(i);
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              },
            ),
          ),
        );
      }),
    );
  }
}
