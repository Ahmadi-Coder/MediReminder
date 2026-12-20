import 'dart:async';

import 'package:flutter/foundation.dart' show kDebugMode;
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
part '../../widgets/auth_shell_layout.dart';

class AuthShell extends StatefulWidget {
  const AuthShell({super.key});

  @override
  State<AuthShell> createState() => _AuthShellState();
}

class _AuthShellState extends State<AuthShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _introController;
  bool _introStarted = false;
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
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5500),
    );
    emailFocus.addListener(_validateEmailOnBlur);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _introController.value = 1;
      _introStarted = true;
      return;
    }
    if (_introStarted) return;
    _introStarted = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _introController.value = 1;
      } else {
        _introController.forward();
      }
    });
  }

  void _replayIntro() {
    if (!kDebugMode) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _introController.value = 1;
      return;
    }
    _introController.forward(from: 0);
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
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _buildShell(context);
}
