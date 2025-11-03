// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'outfit_idea.dart';

@immutable
class _OutfitItem implements OutfitItem {
  const _OutfitItem({
    required this.type,
    required this.fit,
    required this.color,
    this.brand,
    this.link,
  });

  @override
  final String type;
  @override
  final String fit;
  @override
  final String color;
  @override
  final String? brand;
  @override
  final String? link;

  @override
  Map<String, dynamic> toJson() => _$OutfitItemToJson(this);
}

@immutable
class _OutfitIdea implements OutfitIdea {
  const _OutfitIdea({
    required this.id,
    this.userId,
    required this.title,
    this.description,
    required this.culture,
    this.styles = const <String>[],
    this.colors = const <String>[],
    this.items = const <OutfitItem>[],
    required this.imageUrl,
    required this.source,
    this.likeCount = 0,
    this.saveCount = 0,
    required this.createdAt,
  });

  @override
  final String id;
  @override
  final String? userId;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String culture;
  @override
  final List<String> styles;
  @override
  final List<String> colors;
  @override
  final List<OutfitItem> items;
  @override
  final String imageUrl;
  @override
  final String source;
  @override
  final int likeCount;
  @override
  final int saveCount;
  @override
  final DateTime createdAt;

  @override
  Map<String, dynamic> toJson() => _$OutfitIdeaToJson(this);
}
