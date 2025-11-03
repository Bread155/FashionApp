// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'feed_item.dart';

FeedItem _$FeedItemFromJson(Map<String, dynamic> json) {
  return _FeedItem(
    id: json['id'] as String,
    type: json['type'] as String,
    title: json['title'] as String?,
    caption: json['caption'] as String?,
    description: json['description'] as String?,
    culture: json['culture'] as String?,
    styles: (json['styles'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    imageUrl: json['image_url'] as String,
    likeCount: (json['like_count'] as num?)?.toInt() ?? 0,
    saveCount: (json['save_count'] as num?)?.toInt() ?? 0,
    createdAt: DateTime.parse(json['created_at'] as String),
    outfit: json['outfit'] == null ? null : OutfitIdea.fromJson(json['outfit'] as Map<String, dynamic>),
    post: json['post'] == null ? null : Post.fromJson(json['post'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$FeedItemToJson(FeedItem instance) => <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'caption': instance.caption,
      'description': instance.description,
      'culture': instance.culture,
      'styles': instance.styles,
      'image_url': instance.imageUrl,
      'like_count': instance.likeCount,
      'save_count': instance.saveCount,
      'created_at': instance.createdAt.toIso8601String(),
      'outfit': instance.outfit?.toJson(),
      'post': instance.post?.toJson(),
    };

FeedResponse _$FeedResponseFromJson(Map<String, dynamic> json) {
  return _FeedResponse(
    items: (json['items'] as List<dynamic>?)
            ?.map((e) => FeedItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        const <FeedItem>[],
    nextCursor: json['nextCursor'] as String?,
  );
}

Map<String, dynamic> _$FeedResponseToJson(FeedResponse instance) => <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };
