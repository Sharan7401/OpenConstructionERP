import 'dart:convert';
import 'dart:io';

class ArkisApiException implements Exception {
  final String message;
  final int? statusCode;
  ArkisApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class ArkisClientApi {
  String baseUrl;
  String? accessToken;

  ArkisClientApi({required this.baseUrl, this.accessToken});

  Uri _uri(String path, [Map<String, String>? query]) {
    final clean = baseUrl.replaceAll(RegExp(r'/+$'), '');
    return Uri.parse('$clean$path').replace(queryParameters: query);
  }

  Future<({int statusCode, String body})> _request(
    String method,
    Uri uri, {
    String? body,
    bool json = true,
  }) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await client.openUrl(method, uri);
      req.headers.set('Accept', 'application/json');
      if (json) req.headers.set('Content-Type', 'application/json');
      if (accessToken != null && accessToken!.isNotEmpty) {
        req.headers.set('Authorization', 'Bearer $accessToken');
      }
      if (body != null) req.write(body);
      final res = await req.close().timeout(const Duration(seconds: 20));
      final resBody = await res.transform(utf8.decoder).join();
      return (statusCode: res.statusCode, body: resBody);
    } finally {
      client.close();
    }
  }

  Future<String> login(String email, String password) async {
    final res = await _request(
      'POST',
      _uri('/api/v1/users/auth/login'),
      body: jsonEncode({'email': email.trim(), 'password': password}),
    );
    if (res.statusCode >= 200 && res.statusCode < 300) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final token = data['access_token'] as String?;
      if (token == null || token.isEmpty) {
        throw ArkisApiException('Invalid server response (missing token).');
      }
      accessToken = token;
      return token;
    }
    String detail = 'Login failed (${res.statusCode})';
    try {
      final err = jsonDecode(res.body) as Map<String, dynamic>;
      if (err['detail'] is String) detail = err['detail'] as String;
    } catch (_) {}
    throw ArkisApiException(detail, res.statusCode);
  }

  Future<Map<String, dynamic>> getMe() async {
    final res = await _request('GET', _uri('/api/v1/users/me'), json: false);
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    }
    throw ArkisApiException('Session expired (${res.statusCode})', res.statusCode);
  }

  Future<List<Map<String, dynamic>>> getProjects() async {
    return _getList('/api/v1/projects/');
  }

  Future<Map<String, dynamic>> getProjectDashboard(String projectId) async {
    return _getMap('/api/v1/projects/$projectId/dashboard/');
  }

  Future<List<Map<String, dynamic>>> getDailyDiaries(String projectId) async {
    return _getList('/api/v1/daily-diary/diaries/', {'project_id': projectId, 'limit': '25'});
  }

  Future<List<Map<String, dynamic>>> getDiaryEntries(String projectId) async {
    return _getList('/api/v1/daily-diary/diary-entries/', {'project_id': projectId, 'limit': '50'});
  }

  Future<List<Map<String, dynamic>>> getDiaryPhotos(String projectId) async {
    return _getList('/api/v1/daily-diary/photos/', {'project_id': projectId, 'limit': '30'});
  }

  Future<List<Map<String, dynamic>>> getSchedules(String projectId) async {
    return _getList('/api/v1/schedule/schedules/', {'project_id': projectId});
  }

  Future<List<Map<String, dynamic>>> getBoqs(String projectId) async {
    return _getList('/api/v1/boq/', {'project_id': projectId});
  }

  Future<List<Map<String, dynamic>>> getContracts(String projectId) async {
    return _getList('/api/v1/contracts/contracts/', {'project_id': projectId});
  }

  Future<List<Map<String, dynamic>>> getProgressClaims(String projectId) async {
    return _getList('/api/v1/contracts/progress-claims/', {'project_id': projectId});
  }

  Future<List<Map<String, dynamic>>> getInvoices(String projectId) async {
    return _getList('/api/v1/finance/invoices/', {'project_id': projectId});
  }

  Future<List<Map<String, dynamic>>> _getList(
    String path, [
    Map<String, String>? query,
  ]) async {
    try {
      final res = await _request('GET', _uri(path, query), json: false);
      if (res.statusCode >= 200 && res.statusCode < 300) {
        final decoded = jsonDecode(res.body);
        if (decoded is List) {
          return decoded.whereType<Map<String, dynamic>>().toList();
        }
        if (decoded is Map<String, dynamic>) {
          final items = decoded['items'] ?? decoded['results'] ?? decoded['data'];
          if (items is List) {
            return items.whereType<Map<String, dynamic>>().toList();
          }
        }
      }
    } catch (_) {}
    return const [];
  }

  Future<Map<String, dynamic>> _getMap(String path) async {
    try {
      final res = await _request('GET', _uri(path), json: false);
      if (res.statusCode >= 200 && res.statusCode < 300) {
        final decoded = jsonDecode(res.body);
        if (decoded is Map<String, dynamic>) return decoded;
      }
    } catch (_) {}
    return const {};
  }
}
