import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  Timer? _timer;

  AuthBloc() : super(const AuthState()) {
    on<PhoneChanged>(
        (event, emit) => emit(state.copyWith(phone: event.phone, error: null)));
    on<ContinuePressed>(_continuePressed);
    on<OtpChanged>(
        (event, emit) => emit(state.copyWith(otp: event.otp, error: null)));
    on<VerifyPressed>(_verifyPressed);
    on<ResendOtp>(_resendOtp);
    on<Tick>((event, emit) {
      if (state.resendSeconds <= 1) {
        _timer?.cancel();
        emit(state.copyWith(resendSeconds: 0));
      } else {
        emit(state.copyWith(resendSeconds: state.resendSeconds - 1));
      }
    });
  }

  Future<void> _continuePressed(
      ContinuePressed event, Emitter<AuthState> emit) async {
    final phone = state.phone.replaceAll(RegExp(r'\D'), '');
    if (phone.length != 10) {
      emit(state.copyWith(
          error: 'Please enter a valid 10-digit mobile number.'));
      return;
    }
    emit(state.copyWith(loading: true, error: null));
    await Future<void>.delayed(const Duration(milliseconds: 550));
    emit(state.copyWith(
        loading: false, otpSent: true, resendSeconds: 30, otp: ''));
    _startTimer();
  }

  Future<void> _verifyPressed(
      VerifyPressed event, Emitter<AuthState> emit) async {
    if (state.otp != '123456') {
      emit(state.copyWith(error: 'Invalid OTP. Use 123456 for this demo.'));
      return;
    }
    emit(state.copyWith(loading: true, error: null));
    await Future<void>.delayed(const Duration(milliseconds: 500));
    emit(state.copyWith(loading: false, verified: true));
  }

  void _resendOtp(ResendOtp event, Emitter<AuthState> emit) {
    if (state.resendSeconds != 0) return;
    emit(state.copyWith(resendSeconds: 30, error: null));
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      add(const AuthEvent.tick());
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
