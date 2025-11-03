import 'package:freezed_annotation/freezed_annotation.dart';

part 'post.freezed.dart';
part 'post.g.dart';

@freezed
class Post with _$Post {
  const factory Post({
    required String id,
    required String userId,
    required String caption,
    @Default(<String>[]) List<String> tags,
    String? culture,
    @Default(<String>[]) List<String> styles,
    required String imageUrl,
    @Default(0) int likeCount,
    @Default(0) int saveCount,
    required DateTime createdAt,
  }) = _Post;

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
}

@freezed
class CreatePostPayload with _$CreatePostPayload {
  const factory CreatePostPayload({
    required String caption,
    @Default(<String>[]) List<String> tags,
    String? culture,
    @Default(<String>[]) List<String> styles,
    required String imageUrl,
  }) = _CreatePostPayload;

  factory CreatePostPayload.fromJson(Map<String, dynamic> json) => _$CreatePostPayloadFromJson(json);
}
