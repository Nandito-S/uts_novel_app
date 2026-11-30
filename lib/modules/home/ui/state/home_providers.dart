import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/dummy_novels.dart';
import '../../logic/novel_model.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.light;
});

final navIndexProvider = StateProvider<int>((ref) {
  return 0;
});

class ReadingHistoryNotifier extends StateNotifier<List<Novel>> {
  ReadingHistoryNotifier()
    : super(dummyNovels.where((novel) => novel.isHistory).toList());

  void removeFromHistory(String novelId) {
    state = state.where((novel) => novel.id != novelId).toList();
  }
}

final readingHistoryProvider =
    StateNotifierProvider<ReadingHistoryNotifier, List<Novel>>((ref) {
      return ReadingHistoryNotifier();
    });

class BookmarkedNovelsNotifier extends StateNotifier<Set<String>> {
  BookmarkedNovelsNotifier()
    : super(
        dummyNovels
            .where((novel) => novel.isBookmarked)
            .map((novel) => novel.id)
            .toSet(),
      );

  void toggleBookmark(String novelId) {
    if (state.contains(novelId)) {
      state = state.where((id) => id != novelId).toSet();
    } else {
      state = {...state, novelId};
    }
  }
}

final bookmarkedNovelsProvider =
    StateNotifierProvider<BookmarkedNovelsNotifier, Set<String>>((ref) {
      return BookmarkedNovelsNotifier();
    });

final selectedTagProvider = StateProvider<String>((ref) {
  return '#Fantasi';
});

final allNovelsProvider = Provider<List<Novel>>((ref) {
  return dummyNovels;
});

final filteredNovelsByTagProvider = Provider<List<Novel>>((ref) {
  final selectedTag = ref.watch(selectedTagProvider);
  final allNovels = ref.watch(allNovelsProvider);
  return allNovels.where((novel) => novel.tags.contains(selectedTag)).toList();
});
