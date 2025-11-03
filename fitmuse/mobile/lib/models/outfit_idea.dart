import 'package:freezed_annotation/freezed_annotation.dart';

part 'outfit_idea.freezed.dart';
part 'outfit_idea.g.dart';

@freezed
class OutfitItem with _$OutfitItem {
  const factory OutfitItem({
    required String type,
    required String fit,
    required String color,
    String? brand,
    String? link,
  }) = _OutfitItem;

  factory OutfitItem.fromJson(Map<String, dynamic> json) => _$OutfitItemFromJson(json);
}

@freezed
class OutfitIdea with _$OutfitIdea {
  const factory OutfitIdea({
    required String id,
    String? userId,
    required String title,
    String? description,
    required String culture,
    @Default(<String>[]) List<String> styles,
    @Default(<String>[]) List<String> colors,
    @Default(<OutfitItem>[]) List<OutfitItem> items,
    required String imageUrl,
    required String source,
    @Default(0) int likeCount,
    @Default(0) int saveCount,
    required DateTime createdAt,
  }) = _OutfitIdea;

  factory OutfitIdea.fromJson(Map<String, dynamic> json) => _$OutfitIdeaFromJson(json);
}
