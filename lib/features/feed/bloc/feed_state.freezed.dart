// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedState {
  String get selectedCategory;
  String get query;
  Set<String> get bookmarks;
  List<ClassifiedAd> get ads;

  /// Create a copy of FeedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FeedStateCopyWith<FeedState> get copyWith =>
      _$FeedStateCopyWithImpl<FeedState>(this as FeedState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedState &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other.bookmarks, bookmarks) &&
            const DeepCollectionEquality().equals(other.ads, ads));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      selectedCategory,
      query,
      const DeepCollectionEquality().hash(bookmarks),
      const DeepCollectionEquality().hash(ads));

  @override
  String toString() {
    return 'FeedState(selectedCategory: $selectedCategory, query: $query, bookmarks: $bookmarks, ads: $ads)';
  }
}

/// @nodoc
abstract mixin class $FeedStateCopyWith<$Res> {
  factory $FeedStateCopyWith(FeedState value, $Res Function(FeedState) _then) =
      _$FeedStateCopyWithImpl;
  @useResult
  $Res call(
      {String selectedCategory,
      String query,
      Set<String> bookmarks,
      List<ClassifiedAd> ads});
}

/// @nodoc
class _$FeedStateCopyWithImpl<$Res> implements $FeedStateCopyWith<$Res> {
  _$FeedStateCopyWithImpl(this._self, this._then);

  final FeedState _self;
  final $Res Function(FeedState) _then;

  /// Create a copy of FeedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedCategory = null,
    Object? query = null,
    Object? bookmarks = null,
    Object? ads = null,
  }) {
    return _then(_self.copyWith(
      selectedCategory: null == selectedCategory
          ? _self.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as String,
      query: null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      bookmarks: null == bookmarks
          ? _self.bookmarks
          : bookmarks // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      ads: null == ads
          ? _self.ads
          : ads // ignore: cast_nullable_to_non_nullable
              as List<ClassifiedAd>,
    ));
  }
}

/// Adds pattern-matching-related methods to [FeedState].
extension FeedStatePatterns on FeedState {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_FeedState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FeedState() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_FeedState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeedState():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_FeedState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeedState() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String selectedCategory, String query,
            Set<String> bookmarks, List<ClassifiedAd> ads)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FeedState() when $default != null:
        return $default(
            _that.selectedCategory, _that.query, _that.bookmarks, _that.ads);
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
  TResult when<TResult extends Object?>(
    TResult Function(String selectedCategory, String query,
            Set<String> bookmarks, List<ClassifiedAd> ads)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeedState():
        return $default(
            _that.selectedCategory, _that.query, _that.bookmarks, _that.ads);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String selectedCategory, String query,
            Set<String> bookmarks, List<ClassifiedAd> ads)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeedState() when $default != null:
        return $default(
            _that.selectedCategory, _that.query, _that.bookmarks, _that.ads);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FeedState implements FeedState {
  const _FeedState(
      {this.selectedCategory = 'All',
      this.query = '',
      final Set<String> bookmarks = const <String>{},
      final List<ClassifiedAd> ads = const <ClassifiedAd>[]})
      : _bookmarks = bookmarks,
        _ads = ads;

  @override
  @JsonKey()
  final String selectedCategory;
  @override
  @JsonKey()
  final String query;
  final Set<String> _bookmarks;
  @override
  @JsonKey()
  Set<String> get bookmarks {
    if (_bookmarks is EqualUnmodifiableSetView) return _bookmarks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_bookmarks);
  }

  final List<ClassifiedAd> _ads;
  @override
  @JsonKey()
  List<ClassifiedAd> get ads {
    if (_ads is EqualUnmodifiableListView) return _ads;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ads);
  }

  /// Create a copy of FeedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FeedStateCopyWith<_FeedState> get copyWith =>
      __$FeedStateCopyWithImpl<_FeedState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FeedState &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality()
                .equals(other._bookmarks, _bookmarks) &&
            const DeepCollectionEquality().equals(other._ads, _ads));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      selectedCategory,
      query,
      const DeepCollectionEquality().hash(_bookmarks),
      const DeepCollectionEquality().hash(_ads));

  @override
  String toString() {
    return 'FeedState(selectedCategory: $selectedCategory, query: $query, bookmarks: $bookmarks, ads: $ads)';
  }
}

/// @nodoc
abstract mixin class _$FeedStateCopyWith<$Res>
    implements $FeedStateCopyWith<$Res> {
  factory _$FeedStateCopyWith(
          _FeedState value, $Res Function(_FeedState) _then) =
      __$FeedStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String selectedCategory,
      String query,
      Set<String> bookmarks,
      List<ClassifiedAd> ads});
}

/// @nodoc
class __$FeedStateCopyWithImpl<$Res> implements _$FeedStateCopyWith<$Res> {
  __$FeedStateCopyWithImpl(this._self, this._then);

  final _FeedState _self;
  final $Res Function(_FeedState) _then;

  /// Create a copy of FeedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? selectedCategory = null,
    Object? query = null,
    Object? bookmarks = null,
    Object? ads = null,
  }) {
    return _then(_FeedState(
      selectedCategory: null == selectedCategory
          ? _self.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as String,
      query: null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      bookmarks: null == bookmarks
          ? _self._bookmarks
          : bookmarks // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      ads: null == ads
          ? _self._ads
          : ads // ignore: cast_nullable_to_non_nullable
              as List<ClassifiedAd>,
    ));
  }
}

// dart format on
