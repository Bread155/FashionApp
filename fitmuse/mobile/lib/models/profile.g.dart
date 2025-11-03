// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'profile.dart';

Profile _$ProfileFromJson(Map<String, dynamic> json) {
  return _Profile(
    userId: json['user_id'] as String,
    displayName: json['display_name'] as String?,
    avatarUrl: json['avatar_url'] as String?,
    bio: json['bio'] as String?,
    heightCm: (json['height_cm'] as num).toInt(),
    weightKg: (json['weight_kg'] as num).toDouble(),
    bodyShape: json['body_shape'] as String,
    skinTone: json['skin_tone'] as String?,
    favColors: (json['fav_colors'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    baseStyles: (json['base_styles'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
    cultures: (json['cultures'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  );
}

Map<String, dynamic> _$ProfileToJson(Profile instance) => <String, dynamic>{
      'user_id': instance.userId,
      'display_name': instance.displayName,
      'avatar_url': instance.avatarUrl,
      'bio': instance.bio,
      'height_cm': instance.heightCm,
      'weight_kg': instance.weightKg,
      'body_shape': instance.bodyShape,
      'skin_tone': instance.skinTone,
      'fav_colors': instance.favColors,
      'base_styles': instance.baseStyles,
      'cultures': instance.cultures,
    };
