import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../features/feed/presentation/feed_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<AuthBloc>(
        create: (_) => AuthBloc(),
        child: const _AuthView(),
      );
}

class _AuthView extends StatefulWidget {
  const _AuthView();
  @override
  State<_AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<_AuthView> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
                child: BlocListener<AuthBloc, AuthState>(
                  listener: (context, state) {
                    if (state.verified) {
                      Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (_) => const FeedPage()));
                    }
                  },
                  child: BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      if (state.otpSent) return _OtpStep(state);
                      return _phoneStep(state);
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  Widget _phoneStep(AuthState state) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Spacer(),
        _BrandMark(),
        const SizedBox(height: 42),
        const Text('Your daily paper,\nnow in your pocket.',
            style: TextStyle(
                fontSize: 42,
                height: .98,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.7)),
        const SizedBox(height: 14),
        const Text(
            'Read the news. Discover local stories. Find classified ads that matter.',
            style: TextStyle(fontSize: 16, color: AppTheme.muted, height: 1.4)),
        const SizedBox(height: 42),
        const Text('PHONE NUMBER',
            style: TextStyle(
                fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          decoration: const InputDecoration(
              counterText: '',
              prefixText: '+91  ',
              prefixStyle: TextStyle(fontWeight: FontWeight.bold)),
          onChanged: (value) =>
              context.read<AuthBloc>().add(AuthEvent.phoneChanged(value)),
        ),
        if (state.error != null)
          Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(state.error!,
                  style:
                      const TextStyle(color: AppTheme.accent, fontSize: 12))),
        const SizedBox(height: 16),
        SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              onPressed: state.loading
                  ? null
                  : () => context
                      .read<AuthBloc>()
                      .add(const AuthEvent.continuePressed()),
              style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.ink,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14))),
              child: state.loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Text('Continue',
                      style: TextStyle(fontWeight: FontWeight.w800)),
            )),
        const SizedBox(height: 12),
        const Center(
            child: Text('By continuing, you agree to the demo terms.',
                style: TextStyle(fontSize: 11, color: AppTheme.muted))),
        const Spacer(),
      ]);

  Widget _OtpStep(AuthState state) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 30),
        Row(children: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_back)),
          const Spacer(),
          const Text('OTP VERIFICATION',
              style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold)),
          const Spacer(),
          const SizedBox(width: 48)
        ]),
        const Spacer(),
        _BrandMark(),
        const SizedBox(height: 34),
        const Text('Check your messages.',
            style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.2)),
        const SizedBox(height: 10),
        Text('We sent a 6-digit code to +91 ${state.phone}.',
            style: const TextStyle(color: AppTheme.muted, fontSize: 15)),
        const SizedBox(height: 30),
        TextField(
          controller: otpController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: 10),
          decoration:
              const InputDecoration(counterText: '', hintText: '••••••'),
          onChanged: (value) =>
              context.read<AuthBloc>().add(AuthEvent.otpChanged(value)),
        ),
        if (state.error != null)
          Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Center(
                  child: Text(state.error!,
                      style: const TextStyle(
                          color: AppTheme.accent, fontSize: 12)))),
        const SizedBox(height: 18),
        SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              onPressed: state.loading
                  ? null
                  : () => context
                      .read<AuthBloc>()
                      .add(const AuthEvent.verifyPressed()),
              style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.ink,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14))),
              child: state.loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Text('Verify & enter',
                      style: TextStyle(fontWeight: FontWeight.w800)),
            )),
        const SizedBox(height: 18),
        Center(
            child: state.resendSeconds > 0
                ? Text('Resend code in ${state.resendSeconds}s',
                    style: const TextStyle(
                        color: AppTheme.muted, fontWeight: FontWeight.w700))
                : TextButton(
                    onPressed: () => context
                        .read<AuthBloc>()
                        .add(const AuthEvent.resendOtp()),
                    child: const Text('Resend OTP',
                        style: TextStyle(
                            color: AppTheme.accent,
                            fontWeight: FontWeight.w800)))),
        const Spacer(),
      ]);
}

class _BrandMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Row(children: [
        Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: AppTheme.accent,
                borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.newspaper_rounded, color: Colors.white)),
        const SizedBox(width: 10),
        const Text('THE DAILY',
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
      ]);
}
