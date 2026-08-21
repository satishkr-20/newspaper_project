// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AuthEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent()';
  }
}

/// @nodoc
class $AuthEventCopyWith<$Res> {
  $AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}

/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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
    TResult Function(PhoneChanged value)? phoneChanged,
    TResult Function(ContinuePressed value)? continuePressed,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(VerifyPressed value)? verifyPressed,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(Tick value)? tick,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PhoneChanged() when phoneChanged != null:
        return phoneChanged(_that);
      case ContinuePressed() when continuePressed != null:
        return continuePressed(_that);
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that);
      case VerifyPressed() when verifyPressed != null:
        return verifyPressed(_that);
      case ResendOtp() when resendOtp != null:
        return resendOtp(_that);
      case Tick() when tick != null:
        return tick(_that);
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
    required TResult Function(PhoneChanged value) phoneChanged,
    required TResult Function(ContinuePressed value) continuePressed,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(VerifyPressed value) verifyPressed,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(Tick value) tick,
  }) {
    final _that = this;
    switch (_that) {
      case PhoneChanged():
        return phoneChanged(_that);
      case ContinuePressed():
        return continuePressed(_that);
      case OtpChanged():
        return otpChanged(_that);
      case VerifyPressed():
        return verifyPressed(_that);
      case ResendOtp():
        return resendOtp(_that);
      case Tick():
        return tick(_that);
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
    TResult? Function(PhoneChanged value)? phoneChanged,
    TResult? Function(ContinuePressed value)? continuePressed,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(VerifyPressed value)? verifyPressed,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(Tick value)? tick,
  }) {
    final _that = this;
    switch (_that) {
      case PhoneChanged() when phoneChanged != null:
        return phoneChanged(_that);
      case ContinuePressed() when continuePressed != null:
        return continuePressed(_that);
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that);
      case VerifyPressed() when verifyPressed != null:
        return verifyPressed(_that);
      case ResendOtp() when resendOtp != null:
        return resendOtp(_that);
      case Tick() when tick != null:
        return tick(_that);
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
    TResult Function(String phone)? phoneChanged,
    TResult Function()? continuePressed,
    TResult Function(String otp)? otpChanged,
    TResult Function()? verifyPressed,
    TResult Function()? resendOtp,
    TResult Function()? tick,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PhoneChanged() when phoneChanged != null:
        return phoneChanged(_that.phone);
      case ContinuePressed() when continuePressed != null:
        return continuePressed();
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that.otp);
      case VerifyPressed() when verifyPressed != null:
        return verifyPressed();
      case ResendOtp() when resendOtp != null:
        return resendOtp();
      case Tick() when tick != null:
        return tick();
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
    required TResult Function(String phone) phoneChanged,
    required TResult Function() continuePressed,
    required TResult Function(String otp) otpChanged,
    required TResult Function() verifyPressed,
    required TResult Function() resendOtp,
    required TResult Function() tick,
  }) {
    final _that = this;
    switch (_that) {
      case PhoneChanged():
        return phoneChanged(_that.phone);
      case ContinuePressed():
        return continuePressed();
      case OtpChanged():
        return otpChanged(_that.otp);
      case VerifyPressed():
        return verifyPressed();
      case ResendOtp():
        return resendOtp();
      case Tick():
        return tick();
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
    TResult? Function(String phone)? phoneChanged,
    TResult? Function()? continuePressed,
    TResult? Function(String otp)? otpChanged,
    TResult? Function()? verifyPressed,
    TResult? Function()? resendOtp,
    TResult? Function()? tick,
  }) {
    final _that = this;
    switch (_that) {
      case PhoneChanged() when phoneChanged != null:
        return phoneChanged(_that.phone);
      case ContinuePressed() when continuePressed != null:
        return continuePressed();
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that.otp);
      case VerifyPressed() when verifyPressed != null:
        return verifyPressed();
      case ResendOtp() when resendOtp != null:
        return resendOtp();
      case Tick() when tick != null:
        return tick();
      case _:
        return null;
    }
  }
}

/// @nodoc

class PhoneChanged implements AuthEvent {
  const PhoneChanged(this.phone);

  final String phone;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PhoneChangedCopyWith<PhoneChanged> get copyWith =>
      _$PhoneChangedCopyWithImpl<PhoneChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PhoneChanged &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phone);

  @override
  String toString() {
    return 'AuthEvent.phoneChanged(phone: $phone)';
  }
}

/// @nodoc
abstract mixin class $PhoneChangedCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $PhoneChangedCopyWith(
          PhoneChanged value, $Res Function(PhoneChanged) _then) =
      _$PhoneChangedCopyWithImpl;
  @useResult
  $Res call({String phone});
}

/// @nodoc
class _$PhoneChangedCopyWithImpl<$Res> implements $PhoneChangedCopyWith<$Res> {
  _$PhoneChangedCopyWithImpl(this._self, this._then);

  final PhoneChanged _self;
  final $Res Function(PhoneChanged) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? phone = null,
  }) {
    return _then(PhoneChanged(
      null == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ContinuePressed implements AuthEvent {
  const ContinuePressed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ContinuePressed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.continuePressed()';
  }
}

/// @nodoc

class OtpChanged implements AuthEvent {
  const OtpChanged(this.otp);

  final String otp;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OtpChangedCopyWith<OtpChanged> get copyWith =>
      _$OtpChangedCopyWithImpl<OtpChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OtpChanged &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otp);

  @override
  String toString() {
    return 'AuthEvent.otpChanged(otp: $otp)';
  }
}

/// @nodoc
abstract mixin class $OtpChangedCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $OtpChangedCopyWith(
          OtpChanged value, $Res Function(OtpChanged) _then) =
      _$OtpChangedCopyWithImpl;
  @useResult
  $Res call({String otp});
}

/// @nodoc
class _$OtpChangedCopyWithImpl<$Res> implements $OtpChangedCopyWith<$Res> {
  _$OtpChangedCopyWithImpl(this._self, this._then);

  final OtpChanged _self;
  final $Res Function(OtpChanged) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? otp = null,
  }) {
    return _then(OtpChanged(
      null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class VerifyPressed implements AuthEvent {
  const VerifyPressed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VerifyPressed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.verifyPressed()';
  }
}

/// @nodoc

class ResendOtp implements AuthEvent {
  const ResendOtp();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ResendOtp);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.resendOtp()';
  }
}

/// @nodoc

class Tick implements AuthEvent {
  const Tick();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Tick);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.tick()';
  }
}

// dart format on
