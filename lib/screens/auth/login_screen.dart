import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/apk_download_button.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/app_logo.dart';
import '../../models/user_account.dart';
import '../../services/auth_service.dart';
import 'auth_shell.dart';

/// Email + password login backed by the local [AuthService].
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _passwordFocus = FocusNode();

  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _loading = true);
    final AuthService auth = context.read<AuthService>();
    final AuthResult result = await auth.login(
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

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final bool wide = AuthLayoutScope.isWide(context);

    return AuthShell(
      maxWidth: 500,
      aside: const AuthShowcase(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (wide) ...<Widget>[
            const Align(
              alignment: Alignment.centerLeft,
              child: AuthKicker(
                label: 'MEMBER SIGN IN',
                icon: Icons.lock_outline_rounded,
              ),
            ),
            const SizedBox(height: 16),
          ] else ...<Widget>[
            const SizedBox(height: 2),
            const Center(
              child: BrandLockup(logoSize: 62, fontSize: 21, showTagline: true),
            ),
            const SizedBox(height: 24),
          ],
          Text(
            'Welcome back',
            style: wide
                ? context.textTheme.displaySmall?.copyWith(fontSize: 31)
                : context.textTheme.headlineLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'Log in to continue exploring your work terms and rights.',
            style: context.textTheme.bodyMedium,
          ),
          const SizedBox(height: 22),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  key: const Key('login_email'),
                  controller: _emailController,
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
                const SizedBox(height: 14),
                TextFormField(
                  key: const Key('login_password'),
                  controller: _passwordController,
                  focusNode: _passwordFocus,
                  obscureText: _obscure,
                  textInputAction: TextInputAction.done,
                  autofillHints: const <String>[AutofillHints.password],
                  validator: Validators.loginPassword,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    suffixIcon: IconButton(
                      key: const Key('login_password_visibility'),
                      tooltip: _obscure ? 'Show password' : 'Hide password',
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(
                        _obscure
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
          const SizedBox(height: 22),
          PrimaryButton(
            key: const Key('login_submit'),
            label: 'Log In',
            icon: Icons.login_rounded,
            isLoading: _loading,
            onPressed: _submit,
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 2,
            children: <Widget>[
              Text('New to WORKTERMS?', style: context.textTheme.bodyMedium),
              TextButton(
                key: const Key('login_go_register'),
                onPressed: _loading
                    ? null
                    : () =>
                          Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.register),
                child: const Text('Create account'),
              ),
            ],
          ),
          const SizedBox(height: 12),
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
          const ApkDownloadButton(topSpacing: 12),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Educational guide  •  Not legal advice',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
                color: palette.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
