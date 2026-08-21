import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/mock_repository.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  FeedBloc() : super(const FeedState(ads: MockRepository.ads)) {
    on<CategorySelected>((event, emit) =>
        emit(state.copyWith(selectedCategory: event.category)));
    on<SearchChanged>(
        (event, emit) => emit(state.copyWith(query: event.query)));
    on<ToggleBookmark>((event, emit) {
      final next = {...state.bookmarks};
      next.contains(event.id) ? next.remove(event.id) : next.add(event.id);
      emit(state.copyWith(bookmarks: next));
    });
  }

  List<dynamic> get filteredAds {
    final q = state.query.trim().toLowerCase();
    return state.ads.where((ad) {
      final categoryOk = state.selectedCategory == 'All' ||
          ad.category == state.selectedCategory;
      final searchOk = q.isEmpty ||
          '${ad.title} ${ad.description} ${ad.location}'
              .toLowerCase()
              .contains(q);
      return categoryOk && searchOk;
    }).toList();
  }
}
