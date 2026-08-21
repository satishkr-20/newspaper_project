import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/models/classified_ad.dart';

part 'feed_state.freezed.dart';

@freezed
sealed class FeedState with _$FeedState {
  const factory FeedState({
    @Default('All') String selectedCategory,
    @Default('') String query,
    @Default(<String>{}) Set<String> bookmarks,
    @Default(<ClassifiedAd>[]) List<ClassifiedAd> ads,
  }) = _FeedState;
}
