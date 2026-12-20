// The layout shares the private State implementation in this Dart library.
// ignore_for_file: invalid_use_of_protected_member

part of '../screens/auth/auth_screen.dart';

extension _AuthShellLayout on _AuthShellState {
  Widget _buildShell(BuildContext context) {
    final provider = context.read<AuthProvider>();
    final size = MediaQuery.sizeOf(context);
    final headerHeight = (size.height * 0.43).clamp(265.0, 340.0);
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    final animationDuration = disableMotion
        ? Duration.zero
        : const Duration(milliseconds: 380);
    return Scaffold(
      backgroundColor: AppColors.royalBlue,
      body: AnimatedBuilder(
        animation: _introController,
        builder: (context, _) => LayoutBuilder(
          builder: (context, constraints) {
            final intro = _introController.value;
            final contentReveal = _interval(intro, 0.44, 0.7);
            final waveReveal = _interval(intro, 0.43, 0.76);
            final sheetReveal = _interval(intro, 0.55, 0.86);
            final coverFade = _interval(intro, 0.47, 0.7);
            return Stack(
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: contentReveal,
                    child: SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: Column(
                        children: [
                          WaveHeader(
                            height: headerHeight,
                            reveal: waveReveal,
                            variant: createAccount
                                ? 1
                                : (forgotPassword ? 2 : 0),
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
                                        AnimatedSwitcher(
                                          duration: animationDuration,
                                          child: createAccount || forgotPassword
                                              ? IconButton(
                                                  key: const ValueKey(
                                                    'auth-back',
                                                  ),
                                                  tooltip:
                                                      AppStrings.backToLogin,
                                                  constraints:
                                                      const BoxConstraints(
                                                        minWidth: AppSpacing
                                                            .minimumTapTarget,
                                                        minHeight: AppSpacing
                                                            .minimumTapTarget,
                                                      ),
                                                  onPressed: () => setState(() {
                                                    createAccount = false;
                                                    forgotPassword = false;
                                                    resetSent = false;
                                                    fieldErrors.clear();
                                                    serviceError = null;
                                                  }),
                                                  icon: const Icon(
                                                    Icons.arrow_back,
                                                  ),
                                                  color: Colors.white,
                                                )
                                              : const SizedBox(
                                                  key: ValueKey(
                                                    'auth-brand-space',
                                                  ),
                                                  width: AppSpacing
                                                      .minimumTapTarget,
                                                  height: AppSpacing
                                                      .minimumTapTarget,
                                                ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpacing.lg),
                                    AnimatedSwitcher(
                                      duration: animationDuration,
                                      child: Column(
                                        key: ValueKey((
                                          createAccount,
                                          forgotPassword,
                                        )),
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            forgotPassword
                                                ? AppStrings.resetPassword
                                                : createAccount
                                                ? AppStrings.createSomethingNew
                                                : AppStrings.welcomeBack,
                                            style: const TextStyle(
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
                                              color: Colors.white.withValues(
                                                alpha: 0.86,
                                              ),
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
                            offset: Offset(
                              0,
                              -28 -
                                  (1 - sheetReveal) *
                                      constraints.maxHeight *
                                      0.16,
                            ),
                            child: Opacity(
                              opacity: sheetReveal,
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
                                    transitionBuilder: (child, animation) =>
                                        FadeTransition(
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
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: AppColors.royalBlue.withValues(
                        alpha: 1 - coverFade,
                      ),
                    ),
                  ),
                ),
                _buildMovingBrand(
                  intro,
                  constraints.maxWidth,
                  constraints.maxHeight,
                  MediaQuery.paddingOf(context).top,
                ),
                if (kDebugMode)
                  Positioned(
                    top: MediaQuery.paddingOf(context).top + 4,
                    right: 8,
                    child: IconButton(
                      tooltip: AppStrings.replayIntro,
                      onPressed: _replayIntro,
                      icon: const Icon(Icons.replay, color: Colors.white),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  double _interval(double value, double begin, double end) => Curves
      .easeOutCubic
      .transform(((value - begin) / (end - begin)).clamp(0.0, 1.0));

  Widget _buildMovingBrand(
    double progress,
    double width,
    double height,
    double safeTop,
  ) {
    final assembled = _interval(progress, 0, 0.2);
    final nameReveal = _interval(progress, 0.18, 0.34);
    final travel = Curves.easeInOutCubic.transform(
      ((progress - 0.31) / (0.62 - 0.31)).clamp(0.0, 1.0),
    );
    const estimatedWidth = 276.0;
    final left =
        (width - estimatedWidth) / 2 +
        (AppSpacing.lg - (width - estimatedWidth) / 2) * travel;
    final top =
        (height - 96) / 2 +
        (safeTop + AppSpacing.md - (height - 96) / 2) * travel;
    final logoScale = (0.4 + assembled * 0.6) * (1 - travel * 0.56);
    final fontSize = 28 - travel * 10;
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 220),
          opacity: createAccount || forgotPassword
              ? 0
              : _interval(progress, 0, 0.12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.rotate(
                angle: (1 - assembled) * 0.34,
                child: AppLogo(size: 90 * logoScale, progress: assembled),
              ),
              const SizedBox(width: AppSpacing.sm),
              ClipRect(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  widthFactor: nameReveal,
                  child: Text(
                    AppStrings.appName,
                    maxLines: 1,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: fontSize,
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
}
