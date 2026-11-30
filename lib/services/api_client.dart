import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/models/skill.dart';

/// Exception thrown when an API request returns a non-2xx status code.
class ApiException implements Exception {
  const ApiException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  @override
  String toString() => 'ApiException($statusCode): $message';
}

/// HTTP client for the MyPortfolio Django REST Framework backend.
class ApiClient {
  ApiClient({http.Client? client, this.baseUrl = apiBaseUrl})
    : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;

  Uri _uri(String path) => Uri.parse('$baseUrl$path');

  // ============ PROJECT ENDPOINTS ============
  Future<List<Project>> getProjects() async {
    final response = await _client.get(
      _uri('/api/v1/projects/'),
      headers: const {'Accept': 'application/json'},
    );
    _ensureSuccess(response);

    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => Project.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Project> createProject(
    Project project, 
    {required String token,
  }) async {
    // TODO: Send HTTP POST to /api/v1/projects/ with:
    // - headers: Accept, Content-Type (application/json; charset=UTF-8),
    //   and Authorization ('Token $token')
    // - body: jsonEncode(project.toJson())
    final response = await _client.post(
      _uri('/api/v1/projects/'),
      headers: {
        'Accept' : 'application/json',
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization' : 'Token $token',
      },
      body: jsonEncode(project.toJson())
    );
    _ensureSuccess(response);

    // Call _ensureSuccess(response), decode the JSON object, and return Project.fromJson(...)
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return Project.fromJson(decoded);
  }


  // ============ EDUCATION ENDPOINTS ============
  Future<List<Education>> getEducations() async {
    final response = await _client.get(
      _uri('/api/v1/educations/'),
      headers: const {'Accept': 'application/json'},
    );
    _ensureSuccess(response);

    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => Education.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Education> createEducation(
    Education education, 
    {required String token,
  }) async {
    // TODO: Send HTTP POST to /api/v1/projects/ with:
    // - headers: Accept, Content-Type (application/json; charset=UTF-8),
    //   and Authorization ('Token $token')
    // - body: jsonEncode(project.toJson())
    final response = await _client.post(
      _uri('/api/v1/educations/'),
      headers: {
        'Accept' : 'application/json',
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization' : 'Token $token',
      },
      body: jsonEncode(education.toJson())
    );
    _ensureSuccess(response);

    // Call _ensureSuccess(response), decode the JSON object, and return Project.fromJson(...)
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return Education.fromJson(decoded);
  }


  // ============ SKILL ENDPOINTS ============
  Future<Map<String, List<Skill>>> getSkills() async {
    final response = await _client.get(
      _uri('/api/v1/skills/'),
      headers: const {'Accept': 'application/json'},
    );

    _ensureSuccess(response);

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;

    final hardskills = (decoded['hardskills'] as List<dynamic>? ?? [])
        .map((item) => Skill.fromJson(item as Map<String, dynamic>))
        .toList();

    final softskills = (decoded['softskills'] as List<dynamic>? ?? [])
        .map((item) => Skill.fromJson(item as Map<String, dynamic>))
        .toList();

    return {
      'hardskills': hardskills,
      'softskills': softskills,
    };
  }

  Future<Skill> createSkill(
    Skill skill, 
    {required String token,
  }) async {
    // TODO: Send HTTP POST to /api/v1/projects/ with:
    // - headers: Accept, Content-Type (application/json; charset=UTF-8),
    //   and Authorization ('Token $token')
    // - body: jsonEncode(project.toJson())
    final response = await _client.post(
      _uri('/api/v1/skills/'),
      headers: {
        'Accept' : 'application/json',
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization' : 'Token $token',
      },
      body: jsonEncode(skill.toJson())
    );
    _ensureSuccess(response);

    // Call _ensureSuccess(response), decode the JSON object, and return Project.fromJson(...)
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return Skill.fromJson(decoded);
  }


  // ============ AUTHENTICATION ENDPOINTS ============
  Future<String> obtainToken(String username, String password) async {
    // TODO: Send HTTP POST to /api/v1/auth/token/ with JSON body
    // {'username': username, 'password': password}.
    final response = await _client.post(
      _uri("/api/v1/auth/token/"),
      headers: {
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'username' : username,
        'password' : password
      }) 
    );
    _ensureSuccess(response);

    // Call _ensureSuccess(response) and return decoded['token'] as String.
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return decoded['token'] as String;
  }

  Future<void> logout({required String token}) async {
    // TODO: Send HTTP POST to /api/v1/auth/logout/ with Authorization: 'Token $token'
    // and call _ensureSuccess(response).
    final response = await _client.post(
      _uri("/api/v1/auth/logout/"),
      headers: {
        'Authorization' : "Token $token",
        'Accept': 'application/json',
      }
    );

    _ensureSuccess(response);
  }


  void _ensureSuccess(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return;
    }
    throw ApiException(response.statusCode, response.body);
  }
}