// The extensions share a private State implementation in this Dart library.
// ignore_for_file: invalid_use_of_protected_member

part of '../screens/auth/auth_screen.dart';

extension _AuthFormContent on _AuthShellState {
  Widget _introStagger(Widget child, int index) {
    if (MediaQuery.disableAnimationsOf(context) ||
        _introController.isCompleted) {
      return child;
    }
    final start = 0.68 + index * 0.045;
    final end = (start + 0.18).clamp(0.0, 1.0);
    final progress = Curves.easeOutCubic.transform(
      ((_introController.value - start) / (end - start)).clamp(0.0, 1.0),
    );
    return Opacity(
      opacity: progress,
      child: Transform.translate(
        offset: Offset(0, 16 * (1 - progress)),
        child: child,
      ),
    );
  }

  Widget _buildAuthForm(AuthProvider provider) => Column(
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
        _introStagger(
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
          0,
        ),
        const SizedBox(height: AppSpacing.md),
      ],
      _introStagger(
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
        createAccount ? 1 : 0,
      ),
      if (!forgotPassword) ...[
        const SizedBox(height: AppSpacing.md),
        _introStagger(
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
          createAccount ? 2 : 1,
        ),
        if (createAccount) ...[
          const SizedBox(height: AppSpacing.md),
          _introStagger(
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
            3,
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
      _introStagger(
        PrimaryButton(
          label: forgotPassword
              ? AppStrings.sendResetLink
              : createAccount
              ? AppStrings.createAccount
              : AppStrings.logIn,
          loading: isSubmitting,
          onPressed: _submit,
        ),
        4,
      ),
      if (!forgotPassword && provider.firebaseAvailable) ...[
        const SizedBox(height: AppSpacing.lg),
        const OrDivider(),
        const SizedBox(height: AppSpacing.md),
        _introStagger(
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
          5,
        ),
      ],
      if (!forgotPassword) ...[
        const SizedBox(height: AppSpacing.md),
        _introStagger(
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
          6,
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
