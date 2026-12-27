import 'package:news_app/core/models/source_model.dart';

class SourcesResponse {
  final String status;
  final List<SourceModel> sources;
  final String? code;
  final String? message;

  const SourcesResponse({
    required this.status,
    required this.sources,
    this.code,
    this.message,
  });

  bool get isSuccess => status == 'ok';

  factory SourcesResponse.fromJson(Map<String, dynamic> json) {
    final rawSources = (json['sources'] as List<dynamic>?) ?? const [];
    return SourcesResponse(
      status: (json['status'] as String?) ?? 'error',
      sources: rawSources
          .whereType<Map<String, dynamic>>()
          .map(SourceModel.fromJson)
          .toList(),
      code: json['code'] as String?,
      message: json['message'] as String?,
    );
  }
}
