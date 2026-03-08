import 'package:get/get.dart';
import '../services/api_service.dart';
import '../controllers/auth_controller.dart';
import '../controllers/event_controller.dart';
import '../controllers/company_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.put(ApiService(), permanent: true);
    
    // Controllers
    Get.put(AuthController(), permanent: true);
    Get.put(EventController(), permanent: true);
    Get.put(CompanyController(), permanent: true);
  }
}
