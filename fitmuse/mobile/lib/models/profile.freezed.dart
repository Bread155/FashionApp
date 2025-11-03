// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'profile.dart';

@immutable
class _Profile implements Profile {
  const _Profile({
    required this.userId,
    this.displayName,
    this.avatarUrl,
    this.bio,
    required this.heightCm,
    required this.weightKg,
    required this.bodyShape,
    this.skinTone,
    this.favColors = const <String>[],
    this.baseStyles = const <String>[],
    this.cultures = const <String>[],
  });

  @override
  final String userId;
  @override
  final String? displayName;
  @override
  final String? avatarUrl;
  @override
  final String? bio;
  @override
  final int heightCm;
  @override
  final double weightKg;
  @override
  final String bodyShape;
  @override
  final String? skinTone;
  @override
  final List<String> favColors;
  @override
  final List<String> baseStyles;
  @override
  final List<String> cultures;

  @override
  Map<String, dynamic> toJson() => _$ProfileToJson(this);

  @override
  String toString() {
    return 'Profile(userId: $userId, displayName: $displayName, cultures: $cultures)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is _Profile &&
            other.userId == userId &&
            other.displayName == displayName &&
            other.avatarUrl == avatarUrl &&
            other.bio == bio &&
            other.heightCm == heightCm &&
            other.weightKg == weightKg &&
            other.bodyShape == bodyShape &&
            other.skinTone == skinTone &&
            listEquals(other.favColors, favColors) &&
            listEquals(other.baseStyles, baseStyles) &&
            listEquals(other.cultures, cultures));
  }

  @override
  int get hashCode => Object.hash(
        userId,
        displayName,
        avatarUrl,
        bio,
        heightCm,
        weightKg,
        bodyShape,
        skinTone,
        Object.hashAll(favColors),
        Object.hashAll(baseStyles),
        Object.hashAll(cultures),
      );
}
