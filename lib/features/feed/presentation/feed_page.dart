import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/classified_card.dart';
import '../../../core/widgets/newspaper_header.dart';
import '../../../core/widgets/section_label.dart';
import '../../../data/models/classified_ad.dart';
import '../../../data/repositories/mock_repository.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';
import '../../classified/presentation/classified_detail_page.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});
  @override
  Widget build(BuildContext context) =>
      BlocProvider(create: (_) => FeedBloc(), child: const _FeedView());
}

class _FeedView extends StatelessWidget {
  const _FeedView();
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: CustomScrollView(slivers: [
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                sliver: SliverToBoxAdapter(
                    child: NewspaperHeader(
                  eyebrow: 'Wednesday · 19 August 2026',
                  title: 'The Daily Chronicle',
                  trailing: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_rounded)),
                ))),
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                sliver: SliverToBoxAdapter(child: _SearchBar())),
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                sliver: SliverToBoxAdapter(child: _CategoryStrip())),
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
                sliver: SliverToBoxAdapter(child: _LeadStory())),
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 26, 18, 0),
                sliver: SliverToBoxAdapter(child: _NewsSection())),
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 26, 18, 0),
                sliver: SliverToBoxAdapter(
                    child: const SectionLabel(
                        title: 'Classifieds', action: 'Browse'))),
            SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
                sliver: const SliverToBoxAdapter(child: _QuickBrowseHeader())),
            const _ClassifiedGridSliver(),
            const SliverToBoxAdapter(child: SizedBox(height: 30)),
          ]),
        ),
      );
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) => TextField(
        onChanged: (v) =>
            context.read<FeedBloc>().add(FeedEvent.searchChanged(v)),
        decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search stories, ads, places...',
            contentPadding: EdgeInsets.symmetric(vertical: 14)),
      );
}

class _CategoryStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              for (final category in MockRepository.categories) ...[
                CategoryChip(
                    label: category,
                    selected: state.selectedCategory == category,
                    onTap: () => context
                        .read<FeedBloc>()
                        .add(FeedEvent.categorySelected(category))),
                const SizedBox(width: 7),
              ],
            ])),
      );
}

class _LeadStory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final article = MockRepository.articles.first;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AspectRatio(
              aspectRatio: 1.75,
              child: Image.network(article.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const ColoredBox(color: Color(0xFFE2DDD2))))),
      const SizedBox(height: 13),
      Text(article.category,
          style: const TextStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.w900,
              fontSize: 11,
              letterSpacing: 1.5)),
      const SizedBox(height: 5),
      Text(article.title,
          style: const TextStyle(
              fontSize: 30,
              height: 1.02,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.2)),
      const SizedBox(height: 8),
      Text(article.summary,
          style: const TextStyle(
              color: AppTheme.muted, height: 1.4, fontSize: 14)),
    ]);
  }
}

class _NewsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionLabel(title: 'Latest edition'),
        const SizedBox(height: 8),
        SizedBox(
            height: 152,
            child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: MockRepository.articles.length - 1,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, index) {
                  final article = MockRepository.articles[index + 1];
                  return SizedBox(
                      width: 265,
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: SizedBox(
                                    width: 105,
                                    height: 145,
                                    child: Image.network(article.imageUrl,
                                        fit: BoxFit.cover))),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                  Text(article.category,
                                      style: const TextStyle(
                                          color: AppTheme.accent,
                                          fontSize: 9,
                                          fontWeight: FontWeight.w900)),
                                  const SizedBox(height: 5),
                                  Text(article.title,
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          height: 1.05,
                                          fontWeight: FontWeight.w900)),
                                  const Spacer(),
                                  Text(article.time,
                                      style: const TextStyle(
                                          color: AppTheme.muted, fontSize: 10))
                                ]))
                          ]));
                }))
      ]);
}

class _QuickBrowseHeader extends StatelessWidget {
  const _QuickBrowseHeader();
  @override
  Widget build(BuildContext context) => Row(children: [
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
                color: AppTheme.accent,
                borderRadius: BorderRadius.circular(20)),
            child: const Text('QUICK BROWSE',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1))),
        const SizedBox(width: 9),
        const Expanded(
            child: Text('Swipe to flip through ads',
                style: TextStyle(color: AppTheme.muted, fontSize: 12))),
        const Icon(Icons.swipe, size: 17, color: AppTheme.muted),
      ]);
}

class _ClassifiedGridSliver extends StatelessWidget {
  const _ClassifiedGridSliver();
  @override
  Widget build(BuildContext context) => BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          final bloc = context.read<FeedBloc>();
          final ads = bloc.filteredAds.cast<ClassifiedAd>();
          if (ads.isEmpty) {
            return const SliverPadding(
                padding: EdgeInsets.all(28),
                sliver: SliverToBoxAdapter(
                    child: Center(child: Text('No advertisements found.'))));
          }
          final columns = MediaQuery.sizeOf(context).width >= 900 ? 3 : 2;
          return SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final ad = ads[index];
                return ClassifiedCard(
                  ad: ad,
                  saved: state.bookmarks.contains(ad.id),
                  onSave: () => bloc.add(FeedEvent.toggleBookmark(ad.id)),
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ClassifiedDetailPage(ad: ad))),
                );
              }, childCount: ads.length),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: .67),
            ),
          );
        },
      );
}
