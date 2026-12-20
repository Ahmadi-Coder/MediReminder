import 'package:material_ui/material_ui.dart';
import '../../../core/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/app_logo.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  State<OnboardingScreen> createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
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
