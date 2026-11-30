import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/constants/app_colors.dart';
import '../state/home_providers.dart';
import '../components/floating_capsule_nav.dart';
import '../components/home_top_bar.dart';
import '../components/reading_history_slider.dart';
import '../components/tag_discovery_section.dart';
import '../components/top_rated_grid_section.dart';
import '../components/top_weekly_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.of(context).platformBrightness == Brightness.dark);

    final backgroundColor = isDark
        ? AppColors.darkBackground
        : AppColors.lightBackground;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                HomeTopBar(),
                SizedBox(height: 8),
                ReadingHistorySlider(),
                SizedBox(height: 16),
                TopWeeklySection(),
                SizedBox(height: 16),
                TagDiscoverySection(),
                SizedBox(height: 16),
                TopRatedGridSection(),
                SizedBox(height: 110),
              ],
            ),
          ),
          const Positioned(
            bottom: 20,
            left: 24,
            right: 24,
            child: FloatingCapsuleNav(),
          ),
        ],
      ),
    );
  }
}
