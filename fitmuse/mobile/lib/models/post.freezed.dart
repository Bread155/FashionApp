// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'post.dart';

@immutable
class _Post implements Post {
  const _Post({
    required this.id,
    required this.userId,
    required this.caption,
    this.tags = const <String>[],
    this.culture,
    this.styles = const <String>[],
    required this.imageUrl,
    this.likeCount = 0,
    this.saveCount = 0,
    required this.createdAt,
  });

  @override
  final String id;
  @override
  final String userId;
  @override
  final String caption;
  @override
  final List<String> tags;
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
  Map<String, dynamic> toJson() => _$PostToJson(this);
}

@immutable
class _CreatePostPayload implements CreatePostPayload {
  const _CreatePostPayload({
    required this.caption,
    this.tags = const <String>[],
    this.culture,
    this.styles = const <String>[],
    required this.imageUrl,
  });

  @override
  final String caption;
  @override
  final List<String> tags;
  @override
  final String? culture;
  @override
  final List<String> styles;
  @override
  final String imageUrl;

  @override
  Map<String, dynamic> toJson() => _$CreatePostPayloadToJson(this);
}
