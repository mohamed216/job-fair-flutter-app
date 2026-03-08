import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class ApiService {
  late Dio _dio;
  String? _token;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: AppApi.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (_token != null) {
          options.headers['Authorization'] = 'Bearer $_token';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        return handler.next(error);
      },
    ));
  }

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
  }

  Future<void> saveToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  bool get isLoggedIn => _token != null;

  // Auth
  Future<Response> login(String email, String password) async {
    return await _dio.post(AppApi.login, data: {
      'email': email,
      'password': password,
    });
  }

  Future<Response> register(Map<String, dynamic> data) async {
    return await _dio.post(AppApi.register, data: data);
  }

  Future<Response> logout() async {
    return await _dio.post(AppApi.logout);
  }

  Future<Response> getUser() async {
    return await _dio.get(AppApi.user);
  }

  // Events
  Future<Response> getEvents() async {
    return await _dio.get(AppApi.events);
  }

  Future<Response> getEvent(int id) async {
    return await _dio.get('${AppApi.events}/$id');
  }

  // Applicant
  Future<Response> registerForEvent(int eventId, Map<String, dynamic> data) async {
    return await _dio.post(
      AppApi.applicantRegister.replaceAll('{id}', eventId.toString()),
      data: data,
    );
  }

  Future<Response> lookupApplicant(String qrCode) async {
    return await _dio.get('${AppApi.applicantLookup}$qrCode');
  }

  // Company
  Future<Response> getCompanyVisits() async {
    return await _dio.get(AppApi.companyVisits);
  }

  Future<Response> addCompanyVisit(String qrCode) async {
    return await _dio.post(AppApi.companyAddVisit, data: {
      'qr_code': qrCode,
    });
  }
}
