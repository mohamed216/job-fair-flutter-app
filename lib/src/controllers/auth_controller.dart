import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  
  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  Future<void> loadUser() async {
    await _api.loadToken();
    if (_api.isLoggedIn) {
      try {
        final response = await _api.getUser();
        currentUser.value = User.fromJson(response.data);
      } catch (e) {
        await _api.clearToken();
      }
    }
  }

  Future<bool> login(String email, String password) async {
    isLoading.value = true;
    error.value = '';
    
    try {
      final response = await _api.login(email, password);
      await _api.saveToken(response.data['token']);
      currentUser.value = User.fromJson(response.data['user']);
      isLoading.value = false;
      return true;
    } catch (e) {
      error.value = 'Invalid email or password';
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    isLoading.value = true;
    error.value = '';
    
    try {
      final response = await _api.register({
        'name': name,
        'email': email,
        'password': password,
        'role': role,
      });
      await _api.saveToken(response.data['token']);
      currentUser.value = User.fromJson(response.data['user']);
      isLoading.value = false;
      return true;
    } catch (e) {
      error.value = 'Registration failed';
      isLoading.value = false;
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (e) {
      // Ignore
    }
    await _api.clearToken();
    currentUser.value = null;
    Get.offAllNamed('/login');
  }

  bool get isLoggedIn => currentUser.value != null;
  bool get isApplicant => currentUser.value?.isApplicant ?? false;
  bool get isCompany => currentUser.value?.isCompany ?? false;
}
