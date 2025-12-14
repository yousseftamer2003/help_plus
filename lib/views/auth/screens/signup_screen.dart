import 'package:flutter/material.dart';
import 'package:help_plus/controllers/auth_controller.dart';
import 'package:help_plus/generated/l10n.dart';
import 'package:help_plus/views/auth/screens/otp_screen.dart';
import 'package:help_plus/views/auth/widgets/auth_text_field.dart';
import 'package:help_plus/views/auth/widgets/phone_field.dart';
import 'package:help_plus/views/on_boarding/widgets/language_pill.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();

  String _countryCode = '+20';
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _submittedOnce = false;
  bool _isLoading = false;
  bool _acceptTerms = true;

  bool get _canSubmit =>
      _phoneController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty &&
      _confirmPasswordController.text.isNotEmpty &&
      _nameController.text.isNotEmpty &&
      _emailController.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_onFieldChanged);
    _passwordController.addListener(_onFieldChanged);
    _confirmPasswordController.addListener(_onFieldChanged);
    _nameController.addListener(_onFieldChanged);
    _emailController.addListener(_onFieldChanged);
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
    _confirmPasswordController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _nameController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _emailController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    setState(() {
      _submittedOnce = true;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );

      await authController.signUp(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
        acceptTerms: _acceptTerms,
      );

      if (!mounted) return;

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
                        child: _SignupSheet(
                          formKey: _formKey,
                          submittedOnce: _submittedOnce,
                          phoneController: _phoneController,
                          passwordController: _passwordController,
                          confirmPasswordController: _confirmPasswordController,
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
                          onSignupPressed: _handleSignup,
                          obscureConfirmPassword: _obscureConfirmPassword,
                          onToggleObscureConfirmPassword: () => setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          }),
                          nameController: _nameController,
                          nameFocus: _nameFocus,
                          emailController: _emailController,
                          emailFocus: _emailFocus,
                          confirmPasswordFocus: _confirmPasswordFocus,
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
      ),
    );
  }
}

class _SignupSheet extends StatelessWidget {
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
  final VoidCallback onSignupPressed;
  final bool obscureConfirmPassword;
  final VoidCallback onToggleObscureConfirmPassword;
  final TextEditingController nameController;
  final FocusNode nameFocus;
  final TextEditingController emailController;
  final FocusNode emailFocus;
  final TextEditingController confirmPasswordController;
  final FocusNode confirmPasswordFocus;
  final bool isLoading;

  const _SignupSheet({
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
    required this.onSignupPressed,
    required this.obscureConfirmPassword,
    required this.onToggleObscureConfirmPassword,
    required this.nameController,
    required this.nameFocus,
    required this.emailController,
    required this.emailFocus,
    required this.confirmPasswordController,
    required this.confirmPasswordFocus,
    required this.isLoading,
  });

  String? _validatePassword(S s, String? v) {
    if (v == null || v.isEmpty) return s.validation_password_required;

    final hasMinLength = v.length >= 8;
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(v);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(v);
    final hasNumber = RegExp(r'\d').hasMatch(v);
    final hasSpecial = RegExp(r'[^A-Za-z0-9]').hasMatch(v);

    if (!hasMinLength) return s.validation_password_min8;
    if (!hasUppercase) return s.validation_password_uppercase;
    if (!hasLowercase) return s.validation_password_lowercase;
    if (!hasNumber) return s.validation_password_number;
    if (!hasSpecial) return s.validation_password_special;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final password = passwordController.text;
    final hasMinLength = password.length >= 8;
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(password);
    final hasNumber = RegExp(r'\d').hasMatch(password);
    final hasSpecial = RegExp(r'[^A-Za-z0-9]').hasMatch(password);

    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.auth_create_account,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.common_sign_up,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withValues(alpha: 0.65),
                ),
              ),
              const SizedBox(height: 18),
              AuthTextField(
                controller: nameController,
                focusNode: nameFocus,
                labelText: s.field_name_label,
                hintText: s.field_name_hint,
                obscureText: false,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.person_outline,
                validator: (v) {
                  if (v == null || v.isEmpty) return s.validation_name_required;
                  return null;
                },
                onFieldSubmitted: (_) => emailFocus.requestFocus(),
              ),
              const SizedBox(height: 12),
              PhoneField(
                controller: phoneController,
                focusNode: phoneFocus,
                countryCode: countryCode,
                onCountryCodeChanged: onCountryCodeChanged,
                onSubmitted: () => passwordFocus.requestFocus(),
              ),
              const SizedBox(height: 12),
              AuthTextField(
                controller: emailController,
                focusNode: emailFocus,
                labelText: s.field_email_label,
                hintText: s.field_email_hint,
                obscureText: false,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.email_outlined,
                validator: (v) {
                  if (v == null || v.isEmpty)
                    return s.validation_email_required;
                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(v)) {
                    return s.validation_email_invalid;
                  }
                  return null;
                },
                onFieldSubmitted: (_) => confirmPasswordFocus.requestFocus(),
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
                validator: (v) => _validatePassword(s, v),
                onFieldSubmitted: (_) => onSignupPressed(),
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _PasswordRequirementText(
                          text: s.password_req_min8,
                          isMet: hasMinLength,
                        ),
                        _PasswordRequirementText(
                          text: s.password_req_uppercase,
                          isMet: hasUppercase,
                        ),
                        _PasswordRequirementText(
                          text: s.password_req_lowercase,
                          isMet: hasLowercase,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _PasswordRequirementText(
                          text: s.password_req_number,
                          isMet: hasNumber,
                        ),
                        _PasswordRequirementText(
                          text: s.password_req_special,
                          isMet: hasSpecial,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              AuthTextField(
                controller: confirmPasswordController,
                focusNode: confirmPasswordFocus,
                labelText: s.field_confirm_password_label,
                hintText: s.field_confirm_password_hint,
                obscureText: obscureConfirmPassword,
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.done,
                prefixIcon: Icons.lock_outline,
                suffix: IconButton(
                  tooltip: obscureConfirmPassword
                      ? s.tooltip_show_password
                      : s.tooltip_hide_password,
                  onPressed: onToggleObscureConfirmPassword,
                  icon: Icon(
                    obscureConfirmPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return s.validation_confirm_password_required;
                  }
                  if (v != passwordController.text) {
                    return s.validation_passwords_not_match;
                  }
                  return _validatePassword(s, v);
                },
                onFieldSubmitted: (_) => onSignupPressed(),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 60,
                child: ElevatedButton(
                  onPressed: isLoading ? null : onSignupPressed,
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
                          s.common_sign_up,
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
                    s.common_already_have_account,
                    style: TextStyle(
                      color: Colors.black.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      s.common_login,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PasswordRequirementText extends StatelessWidget {
  final String text;
  final bool isMet;

  const _PasswordRequirementText({required this.text, required this.isMet});

  @override
  Widget build(BuildContext context) {
    final color = isMet ? Colors.green : Colors.red;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(text, style: TextStyle(fontSize: 12, color: color)),
    );
  }
}
