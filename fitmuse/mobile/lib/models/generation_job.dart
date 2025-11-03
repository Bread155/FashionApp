import 'package:freezed_annotation/freezed_annotation.dart';

import 'outfit_idea.dart';

part 'generation_job.freezed.dart';
part 'generation_job.g.dart';

@freezed
class GenerationJob with _$GenerationJob {
  const factory GenerationJob({
    required String id,
    required String status,
    DateTime? createdAt,
    Map<String, dynamic>? result,
    String? error,
  }) = _GenerationJob;

  factory GenerationJob.fromJson(Map<String, dynamic> json) => _$GenerationJobFromJson(json);
}

extension GenerationJobOutfits on GenerationJob {
  List<OutfitIdea> get outfits {
    final data = result?['outfits'];
    if (data is List) {
      return data.map((e) => OutfitIdea.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    }
    return const [];
  }
}
