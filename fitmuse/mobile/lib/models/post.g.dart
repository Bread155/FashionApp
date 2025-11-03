// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'post.dart';

Post _$PostFromJson(Map<String, dynamic> json) {
  return _Post(
    id: json['id'] as String,
    userId: json['user_id'] as String,
    caption: json['caption'] as String,
    tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    culture: json['culture'] as String?,
    styles: (json['styles'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    imageUrl: json['image_url'] as String,
    likeCount: (json['like_count'] as num?)?.toInt() ?? 0,
    saveCount: (json['save_count'] as num?)?.toInt() ?? 0,
    createdAt: DateTime.parse(json['created_at'] as String),
  );
}

Map<String, dynamic> _$PostToJson(Post instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'caption': instance.caption,
      'tags': instance.tags,
      'culture': instance.culture,
      'styles': instance.styles,
      'image_url': instance.imageUrl,
      'like_count': instance.likeCount,
      'save_count': instance.saveCount,
      'created_at': instance.createdAt.toIso8601String(),
    };

CreatePostPayload _$CreatePostPayloadFromJson(Map<String, dynamic> json) {
  return _CreatePostPayload(
    caption: json['caption'] as String,
    tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    culture: json['culture'] as String?,
    styles: (json['styles'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    imageUrl: json['image_url'] as String,
  );
}

Map<String, dynamic> _$CreatePostPayloadToJson(CreatePostPayload instance) => <String, dynamic>{
      'caption': instance.caption,
      'tags': instance.tags,
      'culture': instance.culture,
      'styles': instance.styles,
      'image_url': instance.imageUrl,
    };
