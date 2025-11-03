// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'outfit_idea.dart';

OutfitItem _$OutfitItemFromJson(Map<String, dynamic> json) {
  return _OutfitItem(
    type: json['type'] as String,
    fit: json['fit'] as String,
    color: json['color'] as String,
    brand: json['brand'] as String?,
    link: json['link'] as String?,
  );
}

Map<String, dynamic> _$OutfitItemToJson(OutfitItem instance) => <String, dynamic>{
      'type': instance.type,
      'fit': instance.fit,
      'color': instance.color,
      'brand': instance.brand,
      'link': instance.link,
    };

OutfitIdea _$OutfitIdeaFromJson(Map<String, dynamic> json) {
  return _OutfitIdea(
    id: json['id'] as String,
    userId: json['user_id'] as String?,
    title: json['title'] as String,
    description: json['description'] as String?,
    culture: json['culture'] as String,
    styles: (json['styles'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    colors: (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    items: (json['items'] as List<dynamic>?)
            ?.map((e) => OutfitItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        const <OutfitItem>[],
    imageUrl: json['image_url'] as String,
    source: json['source'] as String,
    likeCount: (json['like_count'] as num?)?.toInt() ?? 0,
    saveCount: (json['save_count'] as num?)?.toInt() ?? 0,
    createdAt: DateTime.parse(json['created_at'] as String),
  );
}

Map<String, dynamic> _$OutfitIdeaToJson(OutfitIdea instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'title': instance.title,
      'description': instance.description,
      'culture': instance.culture,
      'styles': instance.styles,
      'colors': instance.colors,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'image_url': instance.imageUrl,
      'source': instance.source,
      'like_count': instance.likeCount,
      'save_count': instance.saveCount,
      'created_at': instance.createdAt.toIso8601String(),
    };
