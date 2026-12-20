import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/wave_header.dart';
part '../../widgets/auth_form_parts.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool createAccount = false;
  bool forgotPassword = false;
  bool isSubmitting = false;
  bool showPassword = false;
  bool showConfirmPassword = false;
  bool resetSent = false;
  int cooldownSeconds = 0;
  String? serviceError;
  final Map<String, String?> fieldErrors = {};
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final nameFocus = FocusNode();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final confirmFocus = FocusNode();
  Timer? cooldownTimer;

  @override
  void initState() {
    super.initState();
    emailFocus.addListener(_validateEmailOnBlur);
  }

  void _validateEmailOnBlur() {
    if (emailFocus.hasFocus) return;
    final value = email.text.trim();
    if (RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)) {
      return;
    }
    setState(() => fieldErrors['email'] = AppStrings.invalidEmail);
  }

  Future<void> _submit() async {
    final provider = context.read<AuthProvider>();
    final enteredEmail = email.text.trim();
    fieldErrors.clear();
    serviceError = null;
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(enteredEmail)) {
      fieldErrors['email'] = AppStrings.invalidEmail;
      emailFocus.requestFocus();
      setState(() {});
      return;
    }

    if (createAccount && name.text.trim().isEmpty) {
      fieldErrors['name'] = AppStrings.nameRequired;
      nameFocus.requestFocus();
      setState(() {});
      return;
    }
    if (!forgotPassword && password.text.length < 6) {
      fieldErrors['password'] = AppStrings.passwordTooShort;
      passwordFocus.requestFocus();
      setState(() {});
      return;
    }
    if (createAccount && password.text != confirmPassword.text) {
      fieldErrors['confirmPassword'] = AppStrings.passwordsDoNotMatch;
      confirmFocus.requestFocus();
      setState(() {});
      return;
    }

    setState(() => isSubmitting = true);
    String? error;
    try {
      if (forgotPassword) {
        error = await provider.sendPasswordReset(enteredEmail);
        if (error == null && mounted) {
          setState(() {
            resetSent = true;
            cooldownSeconds = 30;
          });
          cooldownTimer?.cancel();
          cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
            if (!mounted) {
              timer.cancel();
              return;
            }
            if (cooldownSeconds <= 1) {
              timer.cancel();
              setState(() => cooldownSeconds = 0);
            } else {
              setState(() => cooldownSeconds--);
            }
          });
        }
      } else if (createAccount) {
        error = await provider.createAccount(
          name: name.text,
          email: enteredEmail,
          password: password.text,
        );
      } else {
        error = await provider.signIn(
          email: enteredEmail,
          password: password.text,
        );
      }
      if (error != null && mounted) setState(() => serviceError = error);
    } catch (error) {
      if (mounted) {
        setState(() => serviceError = AppStrings.authRequestFailed(error));
      }
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  Future<void> _googleSubmit() async {
    setState(() => isSubmitting = true);
    try {
      final error = await context.read<AuthProvider>().signInWithGoogle();
      if (error != null && mounted) setState(() => serviceError = error);
    } catch (error) {
      if (mounted) {
        setState(() => serviceError = AppStrings.googleSignInFailed(error));
      }
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  void _toggleCreateAccount() {
    setState(() {
      createAccount = !createAccount;
      forgotPassword = false;
      resetSent = false;
      serviceError = null;
      fieldErrors.clear();
    });
  }

  @override
  void dispose() {
    emailFocus.removeListener(_validateEmailOnBlur);
    cooldownTimer?.cancel();
    name.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    nameFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    confirmFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    final size = MediaQuery.sizeOf(context);
    final headerHeight = (size.height * 0.43).clamp(265.0, 340.0);
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    final animationDuration = disableMotion
        ? Duration.zero
        : const Duration(milliseconds: 380);
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              WaveHeader(
                height: headerHeight,
                variant: createAccount ? 1 : (forgotPassword ? 2 : 0),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.lg,
                      AppSpacing.md,
                      AppSpacing.lg,
                      0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (createAccount || forgotPassword)
                              IconButton(
                                tooltip: AppStrings.backToLogin,
                                constraints: const BoxConstraints(
                                  minWidth: AppSpacing.minimumTapTarget,
                                  minHeight: AppSpacing.minimumTapTarget,
                                ),
                                onPressed: () => setState(() {
                                  createAccount = false;
                                  forgotPassword = false;
                                  resetSent = false;
                                  fieldErrors.clear();
                                  serviceError = null;
                                }),
                                icon: const Icon(Icons.arrow_back),
                                color: Colors.white,
                              )
                            else
                              const AppLogo(size: 38),
                            const SizedBox(width: AppSpacing.sm),
                            const Text(
                              AppStrings.appName,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AnimatedSwitcher(
                          duration: animationDuration,
                          child: Column(
                            key: ValueKey((createAccount, forgotPassword)),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                forgotPassword
                                    ? AppStrings.resetPassword
                                    : createAccount
                                    ? AppStrings.createSomethingNew
                                    : AppStrings.welcomeBack,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                forgotPassword
                                    ? AppStrings.resetEmailPrompt
                                    : AppStrings.welcomeSubtitle,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.86),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -28),
                child: AuthSheet(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.lg,
                      AppSpacing.lg,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    child: AnimatedSwitcher(
                      duration: animationDuration,
                      switchInCurve: Curves.easeInOutCubic,
                      switchOutCurve: Curves.easeInOutCubic,
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.025),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: resetSent
                          ? _buildResetSuccess()
                          : _buildAuthForm(provider),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
