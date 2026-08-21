// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is FeedEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'FeedEvent()';
  }
}

/// @nodoc
class $FeedEventCopyWith<$Res> {
  $FeedEventCopyWith(FeedEvent _, $Res Function(FeedEvent) __);
}

/// Adds pattern-matching-related methods to [FeedEvent].
extension FeedEventPatterns on FeedEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CategorySelected value)? categorySelected,
    TResult Function(SearchChanged value)? searchChanged,
    TResult Function(ToggleBookmark value)? toggleBookmark,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CategorySelected() when categorySelected != null:
        return categorySelected(_that);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case ToggleBookmark() when toggleBookmark != null:
        return toggleBookmark(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CategorySelected value) categorySelected,
    required TResult Function(SearchChanged value) searchChanged,
    required TResult Function(ToggleBookmark value) toggleBookmark,
  }) {
    final _that = this;
    switch (_that) {
      case CategorySelected():
        return categorySelected(_that);
      case SearchChanged():
        return searchChanged(_that);
      case ToggleBookmark():
        return toggleBookmark(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CategorySelected value)? categorySelected,
    TResult? Function(SearchChanged value)? searchChanged,
    TResult? Function(ToggleBookmark value)? toggleBookmark,
  }) {
    final _that = this;
    switch (_that) {
      case CategorySelected() when categorySelected != null:
        return categorySelected(_that);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case ToggleBookmark() when toggleBookmark != null:
        return toggleBookmark(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String category)? categorySelected,
    TResult Function(String query)? searchChanged,
    TResult Function(String id)? toggleBookmark,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CategorySelected() when categorySelected != null:
        return categorySelected(_that.category);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case ToggleBookmark() when toggleBookmark != null:
        return toggleBookmark(_that.id);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String category) categorySelected,
    required TResult Function(String query) searchChanged,
    required TResult Function(String id) toggleBookmark,
  }) {
    final _that = this;
    switch (_that) {
      case CategorySelected():
        return categorySelected(_that.category);
      case SearchChanged():
        return searchChanged(_that.query);
      case ToggleBookmark():
        return toggleBookmark(_that.id);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String category)? categorySelected,
    TResult? Function(String query)? searchChanged,
    TResult? Function(String id)? toggleBookmark,
  }) {
    final _that = this;
    switch (_that) {
      case CategorySelected() when categorySelected != null:
        return categorySelected(_that.category);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case ToggleBookmark() when toggleBookmark != null:
        return toggleBookmark(_that.id);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CategorySelected implements FeedEvent {
  const CategorySelected(this.category);

  final String category;

  /// Create a copy of FeedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategorySelectedCopyWith<CategorySelected> get copyWith =>
      _$CategorySelectedCopyWithImpl<CategorySelected>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategorySelected &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  @override
  String toString() {
    return 'FeedEvent.categorySelected(category: $category)';
  }
}

/// @nodoc
abstract mixin class $CategorySelectedCopyWith<$Res>
    implements $FeedEventCopyWith<$Res> {
  factory $CategorySelectedCopyWith(
          CategorySelected value, $Res Function(CategorySelected) _then) =
      _$CategorySelectedCopyWithImpl;
  @useResult
  $Res call({String category});
}

/// @nodoc
class _$CategorySelectedCopyWithImpl<$Res>
    implements $CategorySelectedCopyWith<$Res> {
  _$CategorySelectedCopyWithImpl(this._self, this._then);

  final CategorySelected _self;
  final $Res Function(CategorySelected) _then;

  /// Create a copy of FeedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(CategorySelected(
      null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SearchChanged implements FeedEvent {
  const SearchChanged(this.query);

  final String query;

  /// Create a copy of FeedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchChangedCopyWith<SearchChanged> get copyWith =>
      _$SearchChangedCopyWithImpl<SearchChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchChanged &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'FeedEvent.searchChanged(query: $query)';
  }
}

/// @nodoc
abstract mixin class $SearchChangedCopyWith<$Res>
    implements $FeedEventCopyWith<$Res> {
  factory $SearchChangedCopyWith(
          SearchChanged value, $Res Function(SearchChanged) _then) =
      _$SearchChangedCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$SearchChangedCopyWithImpl<$Res>
    implements $SearchChangedCopyWith<$Res> {
  _$SearchChangedCopyWithImpl(this._self, this._then);

  final SearchChanged _self;
  final $Res Function(SearchChanged) _then;

  /// Create a copy of FeedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(SearchChanged(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ToggleBookmark implements FeedEvent {
  const ToggleBookmark(this.id);

  final String id;

  /// Create a copy of FeedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ToggleBookmarkCopyWith<ToggleBookmark> get copyWith =>
      _$ToggleBookmarkCopyWithImpl<ToggleBookmark>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ToggleBookmark &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'FeedEvent.toggleBookmark(id: $id)';
  }
}

/// @nodoc
abstract mixin class $ToggleBookmarkCopyWith<$Res>
    implements $FeedEventCopyWith<$Res> {
  factory $ToggleBookmarkCopyWith(
          ToggleBookmark value, $Res Function(ToggleBookmark) _then) =
      _$ToggleBookmarkCopyWithImpl;
  @useResult
  $Res call({String id});
}

/// @nodoc
class _$ToggleBookmarkCopyWithImpl<$Res>
    implements $ToggleBookmarkCopyWith<$Res> {
  _$ToggleBookmarkCopyWithImpl(this._self, this._then);

  final ToggleBookmark _self;
  final $Res Function(ToggleBookmark) _then;

  /// Create a copy of FeedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(ToggleBookmark(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
