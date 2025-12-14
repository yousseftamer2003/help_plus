import 'package:flutter/material.dart';
import 'package:help_plus/controllers/auth_controller.dart';
import 'package:help_plus/generated/l10n.dart';
import 'package:help_plus/views/auth/screens/forget_pass_request_screen.dart';
import 'package:help_plus/views/auth/screens/otp_screen.dart';
import 'package:help_plus/views/auth/screens/signup_screen.dart';
import 'package:help_plus/views/auth/widgets/auth_text_field.dart';
import 'package:help_plus/views/auth/widgets/phone_field.dart';
import 'package:help_plus/views/on_boarding/widgets/language_pill.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();

  String _countryCode = '+20';
  bool _obscurePassword = true;
  bool _submittedOnce = false;
  bool _isLoading = false;

  bool get _canSubmit =>
      _phoneController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_onFieldChanged);
    _passwordController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _phoneController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _passwordController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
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

      await authController.login(
        phone: _phoneController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      // Navigate to OTP screen on success
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(phone: _phoneController.text.trim()),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );

      // Use the error message from controller if available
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
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Align(
                          alignment: AlignmentDirectional.topStart,
                          child: LanguagePill(),
                        ),
                      ),
                      const SizedBox(height: 56),
                      Image.asset(
                        'assets/images/help_icon.png',
                        width: 110,
                        height: 110,
                      ),
                      Text(
                        s.auth_banner_login_features,
                        style: TextStyle(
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
                      child: _LoginSheet(
                        formKey: _formKey,
                        submittedOnce: _submittedOnce,
                        phoneController: _phoneController,
                        passwordController: _passwordController,
                        phoneFocus: _phoneFocus,
                        passwordFocus: _passwordFocus,
                        countryCode: _countryCode,
                        onCountryCodeChanged: (v) => setState(() {
                          _countryCode = v;
                        }),
                        obscurePassword: _obscurePassword,
                        onToggleObscure: () => setState(() {
                          _obscurePassword = !_obscurePassword;
                        }),
                        canSubmit: _canSubmit,
                        onLoginPressed: _onLoginPressed,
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

class _LoginSheet extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final bool submittedOnce;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final FocusNode phoneFocus;
  final FocusNode passwordFocus;
  final String countryCode;
  final ValueChanged<String> onCountryCodeChanged;
  final bool obscurePassword;
  final VoidCallback onToggleObscure;
  final bool canSubmit;
  final VoidCallback onLoginPressed;
  final bool isLoading;

  const _LoginSheet({
    required this.formKey,
    required this.submittedOnce,
    required this.phoneController,
    required this.passwordController,
    required this.phoneFocus,
    required this.passwordFocus,
    required this.countryCode,
    required this.onCountryCodeChanged,
    required this.obscurePassword,
    required this.onToggleObscure,
    required this.canSubmit,
    required this.onLoginPressed,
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
                  s.auth_welcome_back,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  s.common_login,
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
                  onSubmitted: () => passwordFocus.requestFocus(),
                ),
                const SizedBox(height: 12),
                AuthTextField(
                  controller: passwordController,
                  focusNode: passwordFocus,
                  labelText: s.field_password_label,
                  hintText: s.field_password_hint,
                  obscureText: obscurePassword,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  prefixIcon: Icons.lock_outline,
                  suffix: IconButton(
                    tooltip: obscurePassword
                        ? s.tooltip_show_password
                        : s.tooltip_hide_password,
                    onPressed: onToggleObscure,
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty)
                      return s.validation_password_required;
                    if (v.length < 6) return s.validation_password_min6;
                    return null;
                  },
                  onFieldSubmitted: (_) => onLoginPressed(),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      foregroundColor: Colors.black.withValues(alpha: 0.78),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgetPassRequestScreen(),
                        ),
                      );
                    },
                    child: Text(s.common_forgot_password),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    onPressed: canSubmit && !isLoading ? onLoginPressed : null,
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
                            s.common_login,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      s.common_dont_have_account,
                      style: TextStyle(
                        color: Colors.black.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        s.common_sign_up,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
