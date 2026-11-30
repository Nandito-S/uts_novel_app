import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../../shared/constants/app_colors.dart';
import '../state/home_providers.dart';

class ReadingHistorySlider extends ConsumerWidget {
  const ReadingHistorySlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyNovels = ref.watch(readingHistoryProvider);
    final bookmarkedSet = ref.watch(bookmarkedNovelsProvider);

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
    final accentColor = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    if (historyNovels.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            color: surfaceColor.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark
                  ? AppColors.darkBorder
                  : primaryColor.withValues(alpha: 0.15),
              width: isDark ? 0.5 : 1,
            ),
          ),
          child: Center(
            child: Text(
              'Belum ada riwayat bacaan',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                color: textColor.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Lanjutkan Membaca',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
        CarouselSlider.builder(
          itemCount: historyNovels.length,
          options: CarouselOptions(
            height: 215,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            enableInfiniteScroll: historyNovels.length > 1,
          ),
          itemBuilder: (context, index, realIndex) {
            final novel = historyNovels[index];
            final isBookmarked = bookmarkedSet.contains(novel.id);
            final cardWidth = MediaQuery.of(context).size.width * 0.9;
            final coverWidth = (cardWidth * 0.35).clamp(0.0, 127.0);

            return ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(
                    child: ImageFiltered(
                      imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                      child: CachedNetworkImage(
                        imageUrl: novel.coverUrl,
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) =>
                            Container(color: surfaceColor),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      color: isDark
                          ? Colors.black.withValues(alpha: 0.45)
                          : Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                  GlassContainer(
                    height: 215,
                    width: MediaQuery.of(context).size.width * 0.9,
                    isFrostedGlass: false,
                    borderRadius: BorderRadius.circular(20),
                    blur: 12,
                    borderWidth: 0.5,
                    borderColor: isDark
                        ? AppColors.darkBorder
                        : primaryColor.withValues(alpha: 0.2),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        surfaceColor.withValues(alpha: isDark ? 0.65 : 0.8),
                        surfaceColor.withValues(alpha: isDark ? 0.35 : 0.5),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: SizedBox(
                            width: coverWidth,
                            child: Center(
                              child: AspectRatio(
                                aspectRatio: 2 / 3,
                                child: CachedNetworkImage(
                                  imageUrl: novel.coverUrl,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    color: primaryColor.withValues(alpha: 0.1),
                                    child: const Center(
                                      child: SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        color: primaryColor.withValues(
                                          alpha: 0.1,
                                        ),
                                        child: Icon(
                                          LucideIcons.image,
                                          color: primaryColor,
                                        ),
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Text(
                                      novel.title,
                                      style: GoogleFonts.inter(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: textColor,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 28,
                                    height: 28,
                                    child: PopupMenuButton<String>(
                                      padding: EdgeInsets.zero,
                                      icon: Icon(
                                        LucideIcons.moreVertical,
                                        size: 16,
                                        color: textColor.withValues(alpha: 0.7),
                                      ),
                                      onSelected: (value) {},
                                      itemBuilder: (context) => [
                                        PopupMenuItem(
                                          value: 'share',
                                          child: Text(
                                            'Bagikan',
                                            style: GoogleFonts.inter(),
                                          ),
                                        ),
                                        PopupMenuItem(
                                          value: 'report',
                                          child: Text(
                                            'Laporkan',
                                            style: GoogleFonts.inter(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    LucideIcons.star,
                                    size: 13,
                                    color: accentColor,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    novel.rating.toStringAsFixed(1),
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Icon(
                                    LucideIcons.eye,
                                    size: 13,
                                    color: textColor.withValues(alpha: 0.6),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    novel.viewCount,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      color: textColor.withValues(alpha: 0.6),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                novel.synopsis,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                  height: 1.35,
                                  color: textColor.withValues(alpha: 0.75),
                                ),
                              ),
                              Row(
                                children: [
                                  SizedBox(
                                    height: 30,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryColor,
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {},
                                      child: Text(
                                        'Baca',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    tooltip: 'Simpan Bookmark',
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    icon: Icon(
                                      LucideIcons.bookmark,
                                      size: 18,
                                      color: isBookmarked
                                          ? accentColor
                                          : textColor.withValues(alpha: 0.7),
                                    ),
                                    onPressed: () {
                                      ref
                                          .read(
                                            bookmarkedNovelsProvider.notifier,
                                          )
                                          .toggleBookmark(novel.id);
                                    },
                                  ),
                                  const SizedBox(width: 12),
                                  IconButton(
                                    tooltip: 'Hapus Riwayat',
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    icon: Icon(
                                      LucideIcons.trash2,
                                      size: 18,
                                      color: textColor.withValues(alpha: 0.7),
                                    ),
                                    onPressed: () {
                                      ref
                                          .read(readingHistoryProvider.notifier)
                                          .removeFromHistory(novel.id);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
