import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/classified_ad.dart';

class ClassifiedDetailPage extends StatefulWidget {
  final ClassifiedAd ad;
  const ClassifiedDetailPage({super.key, required this.ad});
  @override
  State<ClassifiedDetailPage> createState() => _ClassifiedDetailPageState();
}

class _ClassifiedDetailPageState extends State<ClassifiedDetailPage> {
  bool saved = false;

  @override
  Widget build(BuildContext context) {
    final ad = widget.ad;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 330,
          backgroundColor: AppTheme.paper,
          foregroundColor: AppTheme.ink,
          actions: [
            IconButton(
                onPressed: () => setState(() => saved = !saved),
                icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border)),
            IconButton(
                onPressed: () => _share(context),
                icon: const Icon(Icons.ios_share_rounded)),
          ],
          flexibleSpace: FlexibleSpaceBar(
              background: Stack(fit: StackFit.expand, children: [
            Image.network(ad.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const ColoredBox(color: Color(0xFFE2DDD2))),
            const DecoratedBox(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                  Colors.black26,
                  Colors.transparent,
                  Colors.black54
                ]))),
            Positioned(
                left: 20,
                bottom: 22,
                child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                        color: AppTheme.accent,
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(ad.category.toUpperCase(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1))))
          ])),
        ),
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 40),
            sliver: SliverToBoxAdapter(
                child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ad.title,
                        style: const TextStyle(
                            fontSize: 36,
                            height: 1.02,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.4)),
                    const SizedBox(height: 10),
                    Text(ad.price,
                        style: const TextStyle(
                            fontSize: 22,
                            color: AppTheme.accent,
                            fontWeight: FontWeight.w900)),
                    const SizedBox(height: 18),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      _Meta(
                          icon: Icons.location_on_outlined, value: ad.location),
                      _Meta(
                          icon: Icons.calendar_today_outlined, value: ad.date),
                    ]),
                    const SizedBox(height: 25),
                    const Divider(color: AppTheme.line),
                    const SizedBox(height: 22),
                    const Text('ABOUT THIS AD',
                        style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w900)),
                    const SizedBox(height: 10),
                    Text(ad.description,
                        style: const TextStyle(
                            fontSize: 16, height: 1.55, color: AppTheme.muted)),
                    const SizedBox(height: 30),
                    const Text('CONTACT',
                        style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w900)),
                    const SizedBox(height: 10),
                    Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppTheme.line)),
                        child: Row(children: [
                          Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                  color: AppTheme.ink,
                                  borderRadius: BorderRadius.circular(12)),
                              child: const Icon(Icons.call,
                                  color: Colors.white, size: 19)),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                const Text('Advertiser',
                                    style: TextStyle(
                                        fontSize: 11, color: AppTheme.muted)),
                                const SizedBox(height: 2),
                                Text(ad.contact,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 16))
                              ])),
                          FilledButton(
                              onPressed: () => _share(context),
                              style: FilledButton.styleFrom(
                                  backgroundColor: AppTheme.accent),
                              child: const Text('Contact')),
                        ])),
                  ]),
            )))
      ]),
    );
  }

  void _share(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Share action ready for integration.')));
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final String value;
  const _Meta({required this.icon, required this.value});
  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.line)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 15, color: AppTheme.muted),
        const SizedBox(width: 6),
        Text(value,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))
      ]));
}
