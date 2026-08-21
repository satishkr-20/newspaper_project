import 'package:flutter/material.dart';
import '../../data/models/classified_ad.dart';
import '../theme/app_theme.dart';

class ClassifiedCard extends StatelessWidget {
  final ClassifiedAd ad;
  final bool saved;
  final VoidCallback onTap;
  final VoidCallback onSave;
  const ClassifiedCard(
      {super.key,
      required this.ad,
      required this.saved,
      required this.onTap,
      required this.onSave});

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: AspectRatio(
                  aspectRatio: 1.45,
                  child: Image.network(ad.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const ColoredBox(
                          color: Color(0xFFE9E4DA),
                          child: Icon(Icons.image_outlined))),
                ),
              ),
              const SizedBox(height: 10),
              Row(children: [
                Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: AppTheme.ink,
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(ad.category.toUpperCase(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold))),
                const Spacer(),
                IconButton(
                    onPressed: onSave,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border,
                        size: 19,
                        color: saved ? AppTheme.accent : AppTheme.ink)),
              ]),
              Text(ad.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 18, height: 1.05, fontWeight: FontWeight.w900)),
              const SizedBox(height: 5),
              Text(ad.price,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, color: AppTheme.accent)),
              const SizedBox(height: 5),
              Row(children: [
                const Icon(Icons.location_on_outlined,
                    size: 14, color: AppTheme.muted),
                const SizedBox(width: 3),
                Expanded(
                    child: Text(ad.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: AppTheme.muted, fontSize: 12)))
              ]),
            ]),
          ),
        ),
      );
}
