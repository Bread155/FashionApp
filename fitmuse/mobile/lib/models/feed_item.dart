import 'package:freezed_annotation/freezed_annotation.dart';

import 'outfit_idea.dart';
import 'post.dart';

part 'feed_item.freezed.dart';
part 'feed_item.g.dart';

@freezed
class FeedItem with _$FeedItem {
  const factory FeedItem({
    required String id,
    required String type,
    String? title,
    String? caption,
    String? description,
    String? culture,
    @Default(<String>[]) List<String> styles,
    required String imageUrl,
    @Default(0) int likeCount,
    @Default(0) int saveCount,
    required DateTime createdAt,
    OutfitIdea? outfit,
    Post? post,
  }) = _FeedItem;

  factory FeedItem.fromJson(Map<String, dynamic> json) => _$FeedItemFromJson(json);
}

@freezed
class FeedResponse with _$FeedResponse {
  const factory FeedResponse({
    @Default(<FeedItem>[]) List<FeedItem> items,
    String? nextCursor,
  }) = _FeedResponse;

  factory FeedResponse.fromJson(Map<String, dynamic> json) => _$FeedResponseFromJson(json);
}
