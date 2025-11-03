import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

@freezed
class Profile with _$Profile {
  const factory Profile({
    required String userId,
    String? displayName,
    String? avatarUrl,
    String? bio,
    required int heightCm,
    required double weightKg,
    required String bodyShape,
    String? skinTone,
    @Default(<String>[]) List<String> favColors,
    @Default(<String>[]) List<String> baseStyles,
    @Default(<String>[]) List<String> cultures,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);
}

extension ProfileX on Profile {
  Map<String, dynamic> toJson() => _$ProfileToJson(this);
}
