import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/feed_item.dart';

class PostDetailsScreen extends StatelessWidget {
  const PostDetailsScreen({super.key, this.item});

  final FeedItem? item;

  @override
  Widget build(BuildContext context) {
    final content = item;
    if (content == null) {
      return const Scaffold(body: Center(child: Text('Content unavailable')));
    }
    return Scaffold(
      appBar: AppBar(title: Text(content.title ?? 'Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CachedNetworkImage(
            imageUrl: content.imageUrl,
            placeholder: (context, url) => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
            errorWidget: (context, url, error) => const SizedBox(height: 200, child: Icon(Icons.broken_image)),
          ),
          const SizedBox(height: 16),
          Text(content.caption ?? content.description ?? ''),
          Wrap(
            spacing: 8,
            children: content.styles.map((style) => Chip(label: Text(style))).toList(),
          ),
        ],
      ),
    );
  }
}
