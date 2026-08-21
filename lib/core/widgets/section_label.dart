import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SectionLabel extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const SectionLabel(
      {super.key, required this.title, this.action, this.onAction});
  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
              child: Text(title.toUpperCase(),
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4))),
          if (action != null)
            TextButton(
                onPressed: onAction,
                child: Text(action!,
                    style: const TextStyle(color: AppTheme.accent))),
        ],
      );
}
