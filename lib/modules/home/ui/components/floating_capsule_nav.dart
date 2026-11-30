import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../../shared/constants/app_colors.dart';
import '../state/home_providers.dart';

class FloatingCapsuleNav extends ConsumerWidget {
  const FloatingCapsuleNav({super.key});

  static const List<IconData> _navIcons = [
    LucideIcons.home,
    LucideIcons.search,
    LucideIcons.bookOpen,
    LucideIcons.pencil,
    LucideIcons.messageCircle,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeIndex = ref.watch(navIndexProvider);
    final themeMode = ref.watch(themeModeProvider);
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.of(context).platformBrightness == Brightness.dark);

    final primaryColor = isDark
        ? AppColors.darkPrimary
        : AppColors.lightPrimary;
    final surfaceColor = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurface;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final navWidth = MediaQuery.of(context).size.width - 48;

    return GlassContainer(
      height: 64,
      width: navWidth,
      isFrostedGlass: false,
      borderRadius: BorderRadius.circular(32),
      blur: 16,
      borderWidth: 0.5,
      borderColor: isDark
          ? AppColors.darkBorder
          : primaryColor.withValues(alpha: 0.25),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          surfaceColor.withValues(alpha: isDark ? 0.85 : 0.9),
          surfaceColor.withValues(alpha: isDark ? 0.65 : 0.75),
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_navIcons.length, (index) {
          final icon = _navIcons[index];
          final isActive = index == activeIndex;

          return GestureDetector(
            onTap: () {
              ref.read(navIndexProvider.notifier).state = index;
            },
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              padding: EdgeInsets.symmetric(
                horizontal: isActive ? 16 : 10,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: isActive ? primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: primaryColor.withValues(alpha: 0.35),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                icon,
                size: 20,
                color: isActive
                    ? Colors.white
                    : textColor.withValues(alpha: 0.55),
              ),
            ),
          );
        }),
      ),
    );
  }
}
