// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'generation_job.dart';

GenerationJob _$GenerationJobFromJson(Map<String, dynamic> json) {
  return _GenerationJob(
    id: json['id'] as String,
    status: json['status'] as String,
    createdAt: json['created_at'] == null ? null : DateTime.parse(json['created_at'] as String),
    result: json['result'] == null ? null : Map<String, dynamic>.from(json['result'] as Map),
    error: json['error'] as String?,
  );
}

Map<String, dynamic> _$GenerationJobToJson(GenerationJob instance) => <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
      'result': instance.result,
      'error': instance.error,
    };
