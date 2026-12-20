import 'package:material_ui/material_ui.dart';

import '../../core/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.passwordField = false,
    this.onChanged,
    this.onToggleVisibility,
    this.onFieldSubmitted,
    this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final bool passwordField;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onToggleVisibility;
  final ValueChanged<String>? onFieldSubmitted;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    focusNode: focusNode,
    keyboardType: keyboardType,
    textInputAction: textInputAction,
    autofillHints: autofillHints,
    obscureText: obscureText,
    onChanged: onChanged,
    onSubmitted: onFieldSubmitted,
    decoration: InputDecoration(
      labelText: label,
      errorText: errorText,
      prefixIcon: Icon(icon, color: AppColors.indigo),
      border: const UnderlineInputBorder(),
      suffixIcon: passwordField
          ? IconButton(
              tooltip: obscureText
                  ? AppStrings.passwordShow
                  : AppStrings.passwordHide,
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minimumTapTarget,
                minHeight: AppSpacing.minimumTapTarget,
              ),
              onPressed: onToggleVisibility,
              icon: Icon(
                obscureText
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
            )
          : null,
    ),
  );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.loading = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      onPressed: loading ? null : onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(AppSpacing.minimumTapTarget),
        backgroundColor: AppColors.indigo,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
        ),
      ),
      child: loading
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(label),
    ),
  );
}

class SocialProviderOption {
  const SocialProviderOption({
    required this.name,
    required this.icon,
    required this.onPressed,
    this.iconColor,
  });

  final String name;
  final IconData icon;
  final Color? iconColor;
  final VoidCallback? onPressed;
}

class SocialButtonRow extends StatelessWidget {
  const SocialButtonRow({required this.providers, super.key});

  final List<SocialProviderOption> providers;

  @override
  Widget build(BuildContext context) {
    if (providers.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        for (final provider in providers)
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
              child: Tooltip(
                message: provider.name,
                child: Semantics(
                  button: true,
                  label: provider.name,
                  child: OutlinedButton(
                    onPressed: provider.onPressed,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.socialRadius,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(provider.icon, color: provider.iconColor),
                        const SizedBox(width: AppSpacing.sm),
                        Text(provider.name),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Expanded(child: Divider()),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Text(AppStrings.orContinueWith),
      ),
      const Expanded(child: Divider()),
    ],
  );
}

class AuthSheet extends StatelessWidget {
  const AuthSheet({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppSpacing.sheetRadius),
      ),
    ),
    child: child,
  );
}
