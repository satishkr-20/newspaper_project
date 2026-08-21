import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState({
    @Default('') String phone,
    @Default('') String otp,
    @Default(false) bool loading,
    @Default(false) bool otpSent,
    @Default(false) bool verified,
    @Default(30) int resendSeconds,
    String? error,
  }) = _AuthState;
}
