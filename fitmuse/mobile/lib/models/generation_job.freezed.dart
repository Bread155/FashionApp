// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'generation_job.dart';

@immutable
class _GenerationJob implements GenerationJob {
  const _GenerationJob({
    required this.id,
    required this.status,
    this.createdAt,
    this.result,
    this.error,
  });

  @override
  final String id;
  @override
  final String status;
  @override
  final DateTime? createdAt;
  @override
  final Map<String, dynamic>? result;
  @override
  final String? error;

  @override
  Map<String, dynamic> toJson() => _$GenerationJobToJson(this);
}
