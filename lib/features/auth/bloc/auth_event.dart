import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.phoneChanged(String phone) = PhoneChanged;
  const factory AuthEvent.continuePressed() = ContinuePressed;
  const factory AuthEvent.otpChanged(String otp) = OtpChanged;
  const factory AuthEvent.verifyPressed() = VerifyPressed;
  const factory AuthEvent.resendOtp() = ResendOtp;
  const factory AuthEvent.tick() = Tick;
}
