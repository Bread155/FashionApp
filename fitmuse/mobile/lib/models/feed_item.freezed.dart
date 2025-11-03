// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'feed_item.dart';

@immutable
class _FeedItem implements FeedItem {
  const _FeedItem({
    required this.id,
    required this.type,
    this.title,
    this.caption,
    this.description,
    this.culture,
    this.styles = const <String>[],
    required this.imageUrl,
    this.likeCount = 0,
    this.saveCount = 0,
    required this.createdAt,
    this.outfit,
    this.post,
  });

  @override
  final String id;
  @override
  final String type;
  @override
  final String? title;
  @override
  final String? caption;
  @override
  final String? description;
  @override
  final String? culture;
  @override
  final List<String> styles;
  @override
  final String imageUrl;
  @override
  final int likeCount;
  @override
  final int saveCount;
  @override
  final DateTime createdAt;
  @override
  final OutfitIdea? outfit;
  @override
  final Post? post;

  @override
  Map<String, dynamic> toJson() => _$FeedItemToJson(this);
}

@immutable
class _FeedResponse implements FeedResponse {
  const _FeedResponse({this.items = const <FeedItem>[], this.nextCursor});

  @override
  final List<FeedItem> items;
  @override
  final String? nextCursor;

  @override
  Map<String, dynamic> toJson() => _$FeedResponseToJson(this);
}
