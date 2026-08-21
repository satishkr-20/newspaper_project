import 'package:freezed_annotation/freezed_annotation.dart';

part 'feed_event.freezed.dart';

@freezed
sealed class FeedEvent with _$FeedEvent {
  const factory FeedEvent.categorySelected(String category) = CategorySelected;
  const factory FeedEvent.searchChanged(String query) = SearchChanged;
  const factory FeedEvent.toggleBookmark(String id) = ToggleBookmark;
}
