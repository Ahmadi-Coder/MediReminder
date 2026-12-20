import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/utils/medicine_time.dart';
import '../../core/utils/greeting.dart';
import '../../core/utils/dose_time.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/notification_service.dart';
import '../../domain/entities/medicine.dart';
import '../providers/app_providers.dart';
import '../routes.dart';
import '../../core/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_logo.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/wave_header.dart';

class StartupFlow extends StatefulWidget {
  const StartupFlow({super.key});

  @override
  State<StartupFlow> createState() => _StartupFlowState();
}

class _StartupFlowState extends State<StartupFlow> {
  int stage = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.firebaseSetupError != null) {
      return _FirebaseSetupScreen(message: provider.firebaseSetupError!);
    }

    if (provider.isSignedIn) return const MainShell();

    return switch (stage) {
      0 => _SplashScreen(onNext: () => setState(() => stage = 1)),
      1 => _OnboardingScreen(onNext: () => setState(() => stage = 2)),
      2 => _AuthScreen(onNext: () => setState(() => stage = 3)),
      _ => _AuthScreen(onNext: () => setState(() => stage = 2)),
    };
  }
}

class _FirebaseSetupScreen extends StatelessWidget {
  const _FirebaseSetupScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MediReminder setup')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Connect Firebase to use the real Chrome app',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Add a Firebase Web app and place its web configuration in '
                'assets/firebase/firebase_web_config.json. Then restart Chrome.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashScreen extends StatefulWidget {
  const _SplashScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  State<_SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<_SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<Offset> _nameOffset;
  late final Animation<double> _nameOpacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.42, curve: Curves.easeOutCubic),
    ).drive(Tween<double>(begin: 0.65, end: 1));
    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.38, curve: Curves.easeOut),
    );
    _nameOffset = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.35, 0.7, curve: Curves.easeOutCubic),
          ),
        );
    _nameOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.7, curve: Curves.easeOut),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final reducedMotion = MediaQuery.disableAnimationsOf(context);
      if (reducedMotion) {
        _controller.value = 1;
        Future<void>.delayed(const Duration(milliseconds: 250), () {
          if (mounted) widget.onNext();
        });
      } else {
        _controller.forward().whenComplete(() {
          if (mounted) widget.onNext();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.royalBlue,
    body: Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeTransition(
              opacity: _logoOpacity,
              child: ScaleTransition(
                scale: _logoScale,
                child: const AppLogo(size: 90),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            FadeTransition(
              opacity: _nameOpacity,
              child: SlideTransition(
                position: _nameOffset,
                child: const Text(
                  AppStrings.appName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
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

class _OnboardingScreen extends StatefulWidget {
  const _OnboardingScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  State<_OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<_OnboardingScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  static const _pages = [
    (
      Icons.notifications_active_rounded,
      AppStrings.onboardingReminderTitle,
      AppStrings.onboardingReminderBody,
    ),
    (
      Icons.check_circle_outline_rounded,
      AppStrings.onboardingTrackingTitle,
      AppStrings.onboardingTrackingBody,
    ),
    (
      Icons.health_and_safety_outlined,
      AppStrings.onboardingSafeTitle,
      AppStrings.onboardingSafeBody,
    ),
  ];

  void _advance() {
    if (_pageIndex == _pages.length - 1) {
      widget.onNext();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final illustrationSize = MediaQuery.sizeOf(context).height < 700
        ? 164.0
        : 210.0;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const AppLogo(size: 38),
                  TextButton(
                    onPressed: widget.onNext,
                    child: const Text(AppStrings.skip),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) => setState(() => _pageIndex = index),
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return LayoutBuilder(
                      builder: (context, constraints) {
                        final pageIllustrationSize = constraints.maxHeight < 400
                            ? 136.0
                            : illustrationSize;
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: pageIllustrationSize,
                              height: pageIllustrationSize,
                              decoration: BoxDecoration(
                                color: AppColors.royalBlue.withValues(
                                  alpha: 0.1,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                page.$1,
                                size: pageIllustrationSize * 0.46,
                                color: AppColors.indigo,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              page.$2,
                              style: Theme.of(context).textTheme.headlineSmall,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              page.$3,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(color: AppColors.muted),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == _pageIndex ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == _pageIndex
                          ? AppColors.indigo
                          : AppColors.muted.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _advance,
                  icon: Icon(
                    _pageIndex == _pages.length - 1
                        ? Icons.check_rounded
                        : Icons.arrow_forward_rounded,
                  ),
                  label: Text(
                    _pageIndex == _pages.length - 1
                        ? AppStrings.getStarted
                        : AppStrings.next,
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

class _AuthScreen extends StatefulWidget {
  const _AuthScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  State<_AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<_AuthScreen> {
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
    final provider = context.read<AppProvider>();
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
        setState(() => serviceError = '${AppStrings.requestFailed} $error');
      }
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  Future<void> _googleSubmit() async {
    setState(() => isSubmitting = true);
    try {
      final error = await context.read<AppProvider>().signInWithGoogle();
      if (error != null && mounted) setState(() => serviceError = error);
    } catch (error) {
      if (mounted) {
        setState(() => serviceError = '${AppStrings.googleFailed} $error');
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
    final provider = context.read<AppProvider>();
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

  Widget _buildAuthForm(AppProvider provider) => Column(
    key: ValueKey((createAccount, forgotPassword, resetSent)),
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (serviceError != null) ...[
        Semantics(
          liveRegion: true,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              serviceError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
      ],
      if (createAccount) ...[
        AuthTextField(
          controller: name,
          focusNode: nameFocus,
          label: AppStrings.fullName,
          icon: Icons.person_outline,
          errorText: fieldErrors['name'],
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          onFieldSubmitted: (_) => emailFocus.requestFocus(),
        ),
        const SizedBox(height: AppSpacing.md),
      ],
      AuthTextField(
        controller: email,
        focusNode: emailFocus,
        label: AppStrings.email,
        icon: Icons.email_outlined,
        errorText: fieldErrors['email'],
        keyboardType: TextInputType.emailAddress,
        textInputAction: forgotPassword
            ? TextInputAction.done
            : TextInputAction.next,
        autofillHints: const [AutofillHints.email],
        onFieldSubmitted: (_) {
          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
              .hasMatch(email.text.trim())) {
            setState(() => fieldErrors['email'] = AppStrings.invalidEmail);
            emailFocus.requestFocus();
          } else if (!forgotPassword) {
            passwordFocus.requestFocus();
          } else if (!isSubmitting) {
            _submit();
          }
        },
        onChanged: (_) {
          if (fieldErrors.containsKey('email')) {
            setState(() => fieldErrors.remove('email'));
          }
        },
      ),
      if (!forgotPassword) ...[
        const SizedBox(height: AppSpacing.md),
        AuthTextField(
          controller: password,
          focusNode: passwordFocus,
          label: AppStrings.password,
          icon: Icons.lock_outline,
          errorText: fieldErrors['password'],
          obscureText: !showPassword,
          passwordField: true,
          onToggleVisibility: () =>
              setState(() => showPassword = !showPassword),
          textInputAction: createAccount
              ? TextInputAction.next
              : TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          onFieldSubmitted: (_) {
            if (createAccount) {
              confirmFocus.requestFocus();
            } else if (!isSubmitting) {
              _submit();
            }
          },
        ),
        if (createAccount) ...[
          const SizedBox(height: AppSpacing.md),
          AuthTextField(
            controller: confirmPassword,
            focusNode: confirmFocus,
            label: AppStrings.confirmPassword,
            icon: Icons.lock_outline,
            errorText: fieldErrors['confirmPassword'],
            obscureText: !showConfirmPassword,
            passwordField: true,
            onToggleVisibility: () =>
                setState(() => showConfirmPassword = !showConfirmPassword),
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) {
              if (!isSubmitting) _submit();
            },
          ),
        ],
        if (!createAccount)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => setState(() {
                forgotPassword = true;
                resetSent = false;
                serviceError = null;
              }),
              child: const Text(AppStrings.forgotPassword),
            ),
          ),
      ],
      const SizedBox(height: AppSpacing.sm),
      PrimaryButton(
        label: forgotPassword
            ? AppStrings.sendResetLink
            : createAccount
            ? AppStrings.createAccount
            : AppStrings.logIn,
        loading: isSubmitting,
        onPressed: _submit,
      ),
      if (!forgotPassword && provider.firebaseAvailable) ...[
        const SizedBox(height: AppSpacing.lg),
        const OrDivider(),
        const SizedBox(height: AppSpacing.md),
        SocialButtonRow(
          providers: [
            SocialProviderOption(
              name: AppStrings.google,
              icon: Icons.g_mobiledata,
              iconColor: const Color(0xFF4285F4),
              onPressed: isSubmitting ? null : _googleSubmit,
            ),
          ],
        ),
      ],
      if (!forgotPassword) ...[
        const SizedBox(height: AppSpacing.md),
        Center(
          child: TextButton(
            onPressed: _toggleCreateAccount,
            child: Text(
              createAccount
                  ? AppStrings.alreadyHaveAccountLogIn
                  : AppStrings.noAccount,
            ),
          ),
        ),
      ],
      if (!provider.firebaseAvailable && !forgotPassword) ...[
        const SizedBox(height: AppSpacing.sm),
        const Text(
          AppStrings.demoModeMessage,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted, fontSize: 12),
        ),
      ],
    ],
  );

  Widget _buildResetSuccess() => Column(
    key: const ValueKey('reset-success'),
    children: [
      const Icon(
        Icons.mark_email_read_outlined,
        size: 52,
        color: AppColors.royalBlue,
      ),
      const SizedBox(height: AppSpacing.md),
      const Text(AppStrings.forgotPasswordSuccess, textAlign: TextAlign.center),
      const SizedBox(height: AppSpacing.md),
      PrimaryButton(
        label: AppStrings.backToLogin,
        onPressed: () => setState(() {
          forgotPassword = false;
          resetSent = false;
          serviceError = null;
        }),
      ),
      const SizedBox(height: AppSpacing.sm),
      TextButton(
        onPressed: cooldownSeconds > 0 || isSubmitting ? null : _submit,
        child: Text(
          cooldownSeconds > 0
              ? '${AppStrings.resend} ($cooldownSeconds)'
              : AppStrings.resend,
        ),
      ),
    ],
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardScreen(),
      const MedicinesScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.medication_outlined),
            selectedIcon: Icon(Icons.medication),
            label: 'Medicines',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final now = DateTime.now();
    final upcoming = _upcomingDoses(provider.medicines, now);
    final nextDose = upcoming.isEmpty ? null : upcoming.first;
    final dailyDoseCount = provider.medicines.fold<int>(
      0,
      (total, medicine) => total + medicine.times.length,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediReminder'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _ProfileAvatar(
              name: provider.name,
              photoUrl: provider.photoUrl,
              radius: 20,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${greetingLabelFor(DateTime.now())}${provider.name.trim().isEmpty ? '' : ', ${provider.name.trim().split(' ').first}'}.',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            'Here is your medicine plan for today.',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _HomeStatCard(
                  label: 'Medicines',
                  value: '${provider.medicines.length}',
                  icon: Icons.medication_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _HomeStatCard(
                  label: 'Daily reminders',
                  value: '$dailyDoseCount',
                  icon: Icons.alarm_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Next dose',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.lime,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: nextDose == null
                      ? const Text(
                          'No upcoming dose',
                          style: TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nextDose.medicine.name,
                              style: const TextStyle(
                                color: AppTheme.navy,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${nextDose.medicine.dosage} · '
                              '${_doseDateLabel(nextDose.scheduledAt, now)} '
                              '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(nextDose.scheduledAt))}',
                              style: const TextStyle(color: AppTheme.navy),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            upcoming.isEmpty ? 'Your schedule' : 'Upcoming reminders',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          if (upcoming.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Icon(
                      Icons.medication_outlined,
                      size: 36,
                      color: AppTheme.blue,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.medicines.isEmpty
                          ? 'No medicines added yet'
                          : 'No upcoming reminders',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Add a medicine and set its reminder time to see it here.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.addMedicine),
                      icon: const Icon(Icons.add),
                      label: const Text('Add medicine'),
                    ),
                  ],
                ),
              ),
            )
          else
            ...upcoming.map(
              (dose) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE6EDFF),
                    child: Icon(Icons.alarm, color: AppTheme.blue),
                  ),
                  title: Text(
                    dose.medicine.name,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    '${dose.medicine.dosage} · '
                    '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(dose.scheduledAt))}',
                  ),
                  trailing: Text(_doseDateLabel(dose.scheduledAt, now)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

typedef _UpcomingDose = ({Medicine medicine, DateTime scheduledAt});

List<_UpcomingDose> _upcomingDoses(List<Medicine> medicines, DateTime now) {
  final doses = <_UpcomingDose>[];
  for (var dayOffset = 0; dayOffset < 2; dayOffset++) {
    final date = DateTime(now.year, now.month, now.day + dayOffset);
    for (final medicine in medicines) {
      for (final time in medicine.times) {
        final scheduledAt = MedicineTime.onDate(time, date);
        if (scheduledAt != null && scheduledAt.isAfter(now)) {
          doses.add((medicine: medicine, scheduledAt: scheduledAt));
        }
      }
    }
  }
  doses.sort((left, right) => left.scheduledAt.compareTo(right.scheduledAt));
  return doses.take(4).toList();
}

String _doseDateLabel(DateTime dose, DateTime now) {
  if (dose.year == now.year && dose.month == now.month && dose.day == now.day) {
    return 'Today';
  }
  return 'Tomorrow';
}

class _HomeStatCard extends StatelessWidget {
  const _HomeStatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.blue),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: Theme.of(context).textTheme.titleLarge),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MedicinesScreen extends StatelessWidget {
  const MedicinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('My medicines')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.lime,
        foregroundColor: AppTheme.navy,
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addMedicine),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search medicine...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...provider.medicines.map(
            (medicine) => _MedicineTile(
              medicine: medicine,
              onTap: () => Navigator.of(context)
                  .pushNamed(AppRoutes.medicineDetails, arguments: medicine),
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicineTile extends StatelessWidget {
  const _MedicineTile({required this.medicine, this.onTap});
  final Medicine medicine;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEFE8FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.medication, color: Color(0xFF7048E8)),
        ),
        title: Text(
          medicine.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text('${medicine.dosage} · ${medicine.frequency}'),
        trailing: Text(
          '${medicine.stock} left',
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
      ),
    );
  }
}

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key, this.medicine});
  final Medicine? medicine;

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  bool saving = false;
  late final TextEditingController name;
  late final TextEditingController dosage;
  late final TextEditingController stock;
  late final TextEditingController notes;
  String type = 'Tablet';
  String frequency = 'Once daily';
  final times = <String>[const DoseTime(hour: 8, minute: 0).toStorageString()];

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.medicine?.name);
    dosage = TextEditingController(text: widget.medicine?.dosage);
    stock = TextEditingController(text: widget.medicine?.stock.toString());
    notes = TextEditingController(text: widget.medicine?.notes);
    if (widget.medicine != null) {
      type = widget.medicine!.type;
      frequency = widget.medicine!.frequency;
      times
        ..clear()
        ..addAll(
          widget.medicine!.times.map(
            (value) =>
                DoseTime.fromStorageString(value)?.toStorageString() ?? value,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.medicine != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit medicine' : 'Add medicine')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Medicine name'),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: const InputDecoration(labelText: 'Type'),
            items: ['Tablet', 'Capsule', 'Syrup', 'Injection']
                .map(
                  (value) => DropdownMenuItem(value: value, child: Text(value)),
                )
                .toList(),
            onChanged: (value) => setState(() => type = value!),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: dosage,
                  decoration: const InputDecoration(labelText: 'Dosage'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Stock'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: frequency,
            decoration: const InputDecoration(labelText: 'Frequency'),
            items:
                [
                      'Once daily',
                      'Twice daily',
                      'Three times daily',
                      'Morning',
                      'Night',
                    ]
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
            onChanged: (value) => setState(() => frequency = value!),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Reminder times',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (!mounted) return;
                  if (picked == null) return;
                  final stored = DoseTime(
                    hour: picked.hour,
                    minute: picked.minute,
                  ).toStorageString();
                  if (!times.contains(stored)) {
                    setState(() => times.add(stored));
                  }
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add time'),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: times.map((time) {
              final parsed = DoseTime.fromStorageString(time);
              final label = parsed == null
                  ? time
                  : MaterialLocalizations.of(context).formatTimeOfDay(
                      TimeOfDay(hour: parsed.hour, minute: parsed.minute),
                      alwaysUse24HourFormat: false,
                    );
              return InputChip(
                label: Text(label),
                onDeleted: times.length == 1
                    ? null
                    : () => setState(() => times.remove(time)),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: notes,
            decoration: const InputDecoration(labelText: 'Notes (optional)'),
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: saving
                ? null
                : () async {
                    if (name.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Enter a medicine name.')),
                      );
                      return;
                    }
                    setState(() => saving = true);
                    final medicine = Medicine(
                      id:
                          widget.medicine?.id ??
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name.text.trim(),
                      dosage: dosage.text.trim().isEmpty
                          ? 'As prescribed'
                          : dosage.text.trim(),
                      type: type,
                      frequency: frequency,
                      stock: int.tryParse(stock.text) ?? 0,
                      times: times,
                      notes: notes.text.trim(),
                    );
                    final provider = context.read<AppProvider>();
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      final warning = isEdit
                          ? await provider.updateMedicine(medicine)
                          : await provider.addMedicine(medicine);
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        if (warning != null) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(warning)),
                          );
                        }
                      }
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Could not save medicine: '
                              '${error.toString().replaceFirst('Bad state: ', '')}',
                            ),
                          ),
                        );
                      }
                    } finally {
                      if (context.mounted) setState(() => saving = false);
                    }
                  },
            child: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(isEdit ? 'Update medicine' : 'Save medicine'),
          ),
        ],
      ),
    );
  }
}

class MedicineDetailsScreen extends StatelessWidget {
  const MedicineDetailsScreen({required this.medicine, super.key});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medicine details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFFEFE8FF),
                    child: Icon(
                      Icons.medication,
                      size: 34,
                      color: Color(0xFF7048E8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    medicine.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${medicine.dosage} · ${medicine.type}',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _DetailTile(label: 'Frequency', value: medicine.frequency),
          _DetailTile(
            label: 'Reminder times',
            value: medicine.times
                .map((time) {
                  final parsed = DoseTime.fromStorageString(time);
                  if (parsed == null) return time;
                  return MaterialLocalizations.of(context).formatTimeOfDay(
                    TimeOfDay(hour: parsed.hour, minute: parsed.minute),
                    alwaysUse24HourFormat: false,
                  );
                })
                .join(', '),
          ),
          _DetailTile(label: 'Stock', value: '${medicine.stock} remaining'),
          _DetailTile(
            label: 'Notes',
            value: medicine.notes.isEmpty ? 'None' : medicine.notes,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () =>
                Navigator.of(context)
                    .pushNamed(AppRoutes.editMedicine, arguments: medicine),
            icon: const Icon(Icons.edit),
            label: const Text('Edit medicine'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Delete medicine?'),
                  content: Text(
                    '${medicine.name} and all its reminders will be removed.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                await context.read<AppProvider>().deleteMedicine(medicine.id);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete medicine'),
          ),
        ],
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
          label,
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final records = [...provider.doseHistory]
      ..sort((left, right) => right.scheduledAt.compareTo(left.scheduledAt));
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: records.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.history,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No dose history yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'When you take a dose, tap Taken on its alarm and it '
                      'will be saved here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final record in records)
                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.check_circle,
                        color: Color(0xFF1F9D55),
                      ),
                      title: Text(
                        record.medicineName,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(
                        '${record.dosage} · '
                        '${MaterialLocalizations.of(context).formatMediumDate(record.scheduledAt)} · '
                        '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(record.scheduledAt))}',
                      ),
                      trailing: Text(record.status),
                    ),
                  ),
              ],
            ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: _ProfileAvatar(
              name: provider.name,
              photoUrl: provider.photoUrl,
              radius: 42,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              provider.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Center(
            child: Text(
              provider.email,
              style: const TextStyle(color: AppTheme.muted),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Dark mode'),
              subtitle: Text(
                provider.isDarkMode ? 'Dark appearance' : 'Light appearance',
              ),
              value: provider.isDarkMode,
              onChanged: (enabled) async {
                try {
                  await provider.setDarkMode(enabled);
                } catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not save theme: $error')),
                    );
                  }
                }
              },
            ),
          ),
          if (!kIsWeb)
            Card(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ListTile(
                      leading: Icon(Icons.music_note_outlined),
                      title: Text('Alarm sound'),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: DropdownButtonFormField<String>(
                        initialValue: provider.alarmSoundSettings.toneId,
                        decoration: const InputDecoration(labelText: 'Tone'),
                        items: const [
                          DropdownMenuItem(
                            value: 'beep',
                            child: Text('Loud beep'),
                          ),
                          DropdownMenuItem(
                            value: 'classic',
                            child: Text('Classic alarm'),
                          ),
                          DropdownMenuItem(
                            value: 'gentle',
                            child: Text('Gentle chime'),
                          ),
                        ],
                        onChanged: (toneId) async {
                          if (toneId == null) return;
                          await provider.setAlarmSoundSettings(
                            provider.alarmSoundSettings.copyWith(
                              toneId: toneId,
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          const Text('Volume'),
                          Expanded(
                            child: Slider(
                              value: provider.alarmSoundSettings.volume,
                              min: 0.5,
                              max: 1,
                              divisions: 10,
                              label:
                                  '${(provider.alarmSoundSettings.volume * 100).round()}%',
                              onChanged: (volume) {
                                provider.setAlarmSoundSettings(
                                  provider.alarmSoundSettings.copyWith(
                                    volume: volume,
                                  ),
                                );
                              },
                            ),
                          ),
                          Text(
                            '${(provider.alarmSoundSettings.volume * 100).round()}%',
                          ),
                        ],
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Fade-in'),
                      subtitle: const Text('Increase volume over 3 seconds'),
                      value: provider.alarmSoundSettings.fadeIn,
                      onChanged: (enabled) => provider.setAlarmSoundSettings(
                        provider.alarmSoundSettings.copyWith(fadeIn: enabled),
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Vibration'),
                      value: provider.alarmSoundSettings.vibration,
                      onChanged: (enabled) => provider.setAlarmSoundSettings(
                        provider.alarmSoundSettings.copyWith(
                          vibration: enabled,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          try {
                            await NotificationService.instance.testAlarm();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Alarm test scheduled for 1 second.',
                                  ),
                                ),
                              );
                            }
                          } catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Could not play alarm test: $error',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Test alarm'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (!kIsWeb && !provider.alarmPermissionsGranted)
            Card(
              child: ListTile(
                leading: const Icon(Icons.alarm),
                title: const Text('Alarm permission needed'),
                subtitle: const Text(
                  'Allow notifications and exact alarms for dose reminders.',
                ),
                trailing: TextButton(
                  onPressed: () async {
                    try {
                      final enabled = await provider.enableAlarms();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            enabled
                                ? 'Medicine alarms are enabled.'
                                : 'Alarm permissions were not granted.',
                          ),
                        ),
                      );
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Could not enable alarms: $error'),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text('Enable'),
                ),
              ),
            ),
          if (provider.alarmSetupError != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.error_outline, color: Colors.red),
                title: const Text('Alarm setup issue'),
                subtitle: Text(provider.alarmSetupError!),
              ),
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () => provider.signOut(),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatefulWidget {
  const _ProfileAvatar({
    required this.name,
    required this.photoUrl,
    required this.radius,
  });

  final String name;
  final String? photoUrl;
  final double radius;

  @override
  State<_ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<_ProfileAvatar> {
  bool _imageFailed = false;

  @override
  void didUpdateWidget(covariant _ProfileAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.photoUrl != widget.photoUrl) _imageFailed = false;
  }

  @override
  Widget build(BuildContext context) {
    final photoUrl = widget.photoUrl;
    final showPhoto = photoUrl != null && photoUrl.isNotEmpty && !_imageFailed;
    final initials = widget.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part.substring(0, 1))
        .join()
        .toUpperCase();

    return CircleAvatar(
      radius: widget.radius,
      backgroundColor: AppTheme.navy,
      backgroundImage: showPhoto ? NetworkImage(photoUrl) : null,
      onBackgroundImageError: showPhoto
          ? (error, stackTrace) {
              if (mounted) setState(() => _imageFailed = true);
            }
          : null,
      child: showPhoto
          ? null
          : Text(
              initials.isEmpty ? 'M' : initials,
              style: TextStyle(
                color: Colors.white,
                fontSize: widget.radius * 0.65,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}
