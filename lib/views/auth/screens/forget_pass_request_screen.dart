import 'package:flutter/material.dart';
import 'package:help_plus/controllers/auth_controller.dart';
import 'package:help_plus/generated/l10n.dart';
import 'package:help_plus/views/auth/screens/otp_screen.dart';
import 'package:help_plus/views/auth/widgets/phone_field.dart';
import 'package:help_plus/views/on_boarding/widgets/language_pill.dart';
import 'package:provider/provider.dart';

class ForgetPassRequestScreen extends StatefulWidget {
  const ForgetPassRequestScreen({super.key});

  @override
  State<ForgetPassRequestScreen> createState() =>
      _ForgetPassRequestScreenState();
}

class _ForgetPassRequestScreenState extends State<ForgetPassRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _phoneFocus = FocusNode();

  String _countryCode = '+20';
  bool _submittedOnce = false;
  bool _isLoading = false;

  bool get _canSubmit => _phoneController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _phoneController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  Future<void> _onSendPressed() async {
    setState(() {
      _submittedOnce = true;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
    });

    try {
      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );

      await authController.resetPassRequest(
        phone: _phoneController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(
            phone: _phoneController.text.trim(),
            isPasswordReset: true,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );

      final errorText = authController.errorMessage ?? e.toString();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(errorText),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 4),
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

  @override
  Widget build(BuildContext context) {
    final viewInsetsBottom = MediaQuery.of(context).viewInsets.bottom;
    final s = S.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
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
              child: Stack(
                children: [
                  Column(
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
                      const SizedBox(height: 56),
                      Image.asset(
                        'assets/images/help_icon.png',
                        width: 110,
                        height: 110,
                      ),
                      Text(
                        s.auth_enter_phone_get_otp,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: AnimatedPadding(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOut,
                      padding: EdgeInsets.only(bottom: viewInsetsBottom),
                      child: _ForgetPassSheet(
                        formKey: _formKey,
                        submittedOnce: _submittedOnce,
                        phoneController: _phoneController,
                        phoneFocus: _phoneFocus,
                        countryCode: _countryCode,
                        onCountryCodeChanged: (v) => setState(() {
                          _countryCode = v;
                        }),
                        canSubmit: _canSubmit,
                        onSendPressed: _onSendPressed,
                        isLoading: _isLoading,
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

class _ForgetPassSheet extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final bool submittedOnce;
  final TextEditingController phoneController;
  final FocusNode phoneFocus;
  final String countryCode;
  final ValueChanged<String> onCountryCodeChanged;
  final bool canSubmit;
  final VoidCallback onSendPressed;
  final bool isLoading;

  const _ForgetPassSheet({
    required this.formKey,
    required this.submittedOnce,
    required this.phoneController,
    required this.phoneFocus,
    required this.countryCode,
    required this.onCountryCodeChanged,
    required this.canSubmit,
    required this.onSendPressed,
    required this.isLoading,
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
        child: Form(
          key: formKey,
          autovalidateMode: submittedOnce
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.auth_enter_phone_get_otp,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  s.auth_forgot_password_title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black.withValues(alpha: 0.65),
                  ),
                ),
                const SizedBox(height: 18),
                PhoneField(
                  controller: phoneController,
                  focusNode: phoneFocus,
                  countryCode: countryCode,
                  onCountryCodeChanged: onCountryCodeChanged,
                  onSubmitted: () => onSendPressed(),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    onPressed: canSubmit && !isLoading ? onSendPressed : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.black.withValues(
                        alpha: 0.6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
