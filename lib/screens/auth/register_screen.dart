import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/apk_download_button.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/app_logo.dart';
import '../../models/user_account.dart';
import '../../services/auth_service.dart';
import 'auth_shell.dart';

/// Registration form with validation, password strength and visibility toggles.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmFocus = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _loading = true);
    final AuthService auth = context.read<AuthService>();
    final AuthResult result = await auth.register(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
    if (!mounted) return;
    setState(() => _loading = false);
    if (result.success) {
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRoutes.home, (Route<dynamic> _) => false);
    } else {
      setState(() => _error = result.message);
    }
  }

  Color _strengthColor(String label) {
    final AppPalette palette = context.palette;
    switch (label) {
      case 'Weak':
        return palette.danger;
      case 'Fair':
        return palette.warning;
      case 'Good':
        return AppColors.info;
      case 'Strong':
        return palette.success;
      default:
        return palette.border;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final bool wide = AuthLayoutScope.isWide(context);
    final String password = _passwordController.text;
    final String strengthLabel = Formatters.passwordStrengthLabel(password);
    final double strengthValue = Formatters.passwordStrengthValue(password);

    return AuthShell(
      showBack: !wide,
      maxWidth: 510,
      aside: const AuthShowcase(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (wide) ...<Widget>[
            const Align(
              alignment: Alignment.centerLeft,
              child: AuthKicker(
                label: 'CREATE YOUR SPACE',
                icon: Icons.auto_awesome_rounded,
              ),
            ),
            const SizedBox(height: 14),
          ] else ...<Widget>[
            const Center(
              child: BrandLockup(logoSize: 54, fontSize: 19, showTagline: true),
            ),
            const SizedBox(height: 22),
          ],
          Text(
            'Create your account',
            style: wide
                ? context.textTheme.displaySmall?.copyWith(fontSize: 29)
                : context.textTheme.headlineLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'Start understanding your work, your rights and your responsibilities.',
            style: context.textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  key: const Key('register_name'),
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  autofillHints: const <String>[AutofillHints.name],
                  validator: Validators.name,
                  onFieldSubmitted: (_) => _emailFocus.requestFocus(),
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    hintText: 'e.g. Riya Sharma',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 13),
                TextFormField(
                  key: const Key('register_email'),
                  controller: _emailController,
                  focusNode: _emailFocus,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  autofillHints: const <String>[AutofillHints.email],
                  validator: Validators.email,
                  onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
                  decoration: const InputDecoration(
                    labelText: 'Email address',
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                ),
                const SizedBox(height: 13),
                TextFormField(
                  key: const Key('register_password'),
                  controller: _passwordController,
                  focusNode: _passwordFocus,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.next,
                  autofillHints: const <String>[AutofillHints.newPassword],
                  validator: Validators.password,
                  onChanged: (_) => setState(() {}),
                  onFieldSubmitted: (_) => _confirmFocus.requestFocus(),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'At least 8 characters, letter + number',
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    suffixIcon: IconButton(
                      key: const Key('register_password_visibility'),
                      tooltip: _obscurePassword
                          ? 'Show password'
                          : 'Hide password',
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  alignment: Alignment.topCenter,
                  child: password.isEmpty
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Text(
                                    'Password strength',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                      color: palette.textSecondary,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    strengthLabel,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: _strengthColor(strengthLabel),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: LinearProgressIndicator(
                                  value: strengthValue,
                                  minHeight: 6,
                                  backgroundColor: palette.border,
                                  color: _strengthColor(strengthLabel),
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
                const SizedBox(height: 13),
                TextFormField(
                  key: const Key('register_confirm'),
                  controller: _confirmController,
                  focusNode: _confirmFocus,
                  obscureText: _obscureConfirm,
                  textInputAction: TextInputAction.done,
                  autofillHints: const <String>[AutofillHints.newPassword],
                  validator: (String? value) => Validators.confirmPassword(
                    value,
                    _passwordController.text,
                  ),
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: 'Confirm password',
                    hintText: 'Re-enter your password',
                    prefixIcon: const Icon(Icons.lock_reset_rounded),
                    suffixIcon: IconButton(
                      key: const Key('register_confirm_visibility'),
                      tooltip: _obscureConfirm
                          ? 'Show password'
                          : 'Hide password',
                      onPressed: () =>
                          setState(() => _obscureConfirm = !_obscureConfirm),
                      icon: Icon(
                        _obscureConfirm
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: _error == null
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: AuthErrorBanner(message: _error!),
                  ),
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            key: const Key('register_submit'),
            label: 'Create Account',
            icon: Icons.person_add_alt_1_rounded,
            isLoading: _loading,
            onPressed: _submit,
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 2,
            children: <Widget>[
              Text(
                'Already have an account?',
                style: context.textTheme.bodyMedium,
              ),
              TextButton(
                key: const Key('register_go_login'),
                onPressed: _loading
                    ? null
                    : () =>
                          Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.login),
                child: const Text('Log in'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(
                alpha: context.isDark ? 0.055 : 0.045,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.24)),
            ),
            child: const AuthSecureNote(),
          ),
          const ApkDownloadButton(topSpacing: 10),
        ],
      ),
    );
  }
}
