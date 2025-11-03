import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../models/feed_item.dart';
import '../../services/api_client.dart';
import '../../services/analytics_service.dart';

final feedProvider = StateNotifierProvider<FeedNotifier, AsyncValue<List<FeedItem>>>((ref) {
  final api = ref.watch(apiClientProvider);
  return FeedNotifier(api);
});

class FeedNotifier extends StateNotifier<AsyncValue<List<FeedItem>>> {
  FeedNotifier(this._api) : super(const AsyncLoading()) {
    refresh();
  }

  final ApiClient _api;
  String? _cursor;
  bool _hasMore = true;

  Future<void> refresh() async {
    state = const AsyncLoading();
    _cursor = null;
    _hasMore = true;
    final response = await _api.getFeed();
    _cursor = response.nextCursor;
    _hasMore = response.nextCursor != null;
    state = AsyncData(response.items);
  }

  Future<void> loadMore() async {
    if (!_hasMore) return;
    final current = state.value ?? [];
    final response = await _api.getFeed(cursor: _cursor);
    _cursor = response.nextCursor;
    _hasMore = response.nextCursor != null;
    state = AsyncData([...current, ...response.items]);
  }
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(feedProvider);
    final notifier = ref.read(feedProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FitMuse'),
        actions: [
          IconButton(
            onPressed: () => context.push('/home/profile'),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: feed.when(
        data: (items) => RefreshIndicator(
          onRefresh: notifier.refresh,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              if (index == items.length - 1) {
                notifier.loadMore();
              }
              return FeedCard(item: item);
            },
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Failed to load feed'),
              const SizedBox(height: 8),
              ElevatedButton(onPressed: notifier.refresh, child: const Text('Retry')),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/home/generator'),
        icon: const Icon(Icons.auto_awesome),
        label: const Text('Suggest outfits'),
      ),
    );
  }
}

class FeedCard extends ConsumerWidget {
  const FeedCard({super.key, required this.item});

  final FeedItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analytics = ref.read(analyticsProvider);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => context.push('/home/post/${item.id}', extra: item),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: item.imageUrl,
              placeholder: (context, url) => const AspectRatio(
                aspectRatio: 1,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => const SizedBox(height: 200, child: Icon(Icons.broken_image)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title ?? item.caption ?? 'Outfit', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: item.styles.map((style) => Chip(label: Text(style))).toList(),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.favorite_border),
                        onPressed: () {
                          analytics.likeClicked();
                          ref.read(apiClientProvider).like(item.type, item.id);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.bookmark_border),
                        onPressed: () => ref.read(apiClientProvider).save(item.type, item.id),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
