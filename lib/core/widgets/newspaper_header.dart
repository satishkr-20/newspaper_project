import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NewspaperHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final Widget? trailing;
  const NewspaperHeader(
      {super.key, required this.eyebrow, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Row(children: [
            Expanded(
                child: Text(eyebrow.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 11,
                        letterSpacing: 2,
                        color: AppTheme.muted,
                        fontWeight: FontWeight.w700))),
            if (trailing != null) trailing!,
          ]),
          const SizedBox(height: 5),
          Row(children: [
            Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.1))),
          ]),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppTheme.line),
        ],
      );
}
