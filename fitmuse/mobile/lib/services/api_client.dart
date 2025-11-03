import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../models/generation_job.dart';
import '../models/feed_item.dart';
import '../models/outfit_idea.dart';
import '../models/post.dart';
import '../models/profile.dart';
import 'auth_service.dart';

class ApiClient {
  ApiClient(this._authService);

  final AuthService _authService;
  final String baseUrl = const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8080');

  Future<Map<String, String>> _headers() async {
    final token = _authService.accessToken;
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<GenerationJob> suggestOutfits(Map<String, dynamic> payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/v1/suggest-outfits'),
      headers: await _headers(),
      body: jsonEncode(payload),
    );
    if (response.statusCode >= 400) {
      throw Exception('Failed to create suggestion job');
    }
    return GenerationJob.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<GenerationJob> getJob(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/v1/suggest-outfits/$id'), headers: await _headers());
    if (response.statusCode >= 400) {
      throw Exception('Failed to fetch job');
    }
    return GenerationJob.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<FeedResponse> getFeed({String tab = 'for_you', String? culture, String? cursor}) async {
    final uri = Uri.parse('$baseUrl/v1/feed').replace(queryParameters: {
      'tab': tab,
      if (culture != null) 'culture': culture,
      if (cursor != null) 'cursor': cursor,
    });
    final response = await http.get(uri, headers: await _headers());
    if (response.statusCode >= 400) {
      throw Exception('Failed to load feed');
    }
    return FeedResponse.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<Post> createPost(CreatePostPayload payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/v1/posts'),
      headers: await _headers(),
      body: jsonEncode(payload.toJson()),
    );
    if (response.statusCode >= 400) {
      throw Exception('Failed to create post');
    }
    return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> like(String targetType, String targetId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/v1/like'),
      headers: await _headers(),
      body: jsonEncode({'target_type': targetType, 'target_id': targetId}),
    );
    if (response.statusCode >= 400) {
      throw Exception('Failed to like item');
    }
  }

  Future<void> save(String targetType, String targetId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/v1/save'),
      headers: await _headers(),
      body: jsonEncode({'target_type': targetType, 'target_id': targetId}),
    );
    if (response.statusCode >= 400) {
      throw Exception('Failed to save item');
    }
  }

  Future<void> report(String targetType, String targetId, String reason) async {
    final response = await http.post(
      Uri.parse('$baseUrl/v1/report'),
      headers: await _headers(),
      body: jsonEncode({'target_type': targetType, 'target_id': targetId, 'reason': reason}),
    );
    if (response.statusCode >= 400) {
      throw Exception('Failed to report item');
    }
  }

  Future<Profile> getProfile() async {
    final response = await http.get(Uri.parse('$baseUrl/v1/me'), headers: await _headers());
    if (response.statusCode == 404) {
      throw Exception('Profile not found');
    }
    if (response.statusCode >= 400) {
      throw Exception('Failed to fetch profile');
    }
    return Profile.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<Profile> updateProfile(Profile profile) async {
    final response = await http.put(
      Uri.parse('$baseUrl/v1/me'),
      headers: await _headers(),
      body: jsonEncode(profile.toJson()),
    );
    if (response.statusCode >= 400) {
      throw Exception('Failed to update profile');
    }
    return Profile.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  final auth = ref.watch(authServiceProvider);
  return ApiClient(auth);
});
