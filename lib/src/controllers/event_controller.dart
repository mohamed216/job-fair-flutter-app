import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/event_model.dart';

class EventController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  
  final RxList<Event> events = <Event>[].obs;
  final Rx<Event?> selectedEvent = Rx<Event?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    isLoading.value = true;
    error.value = '';
    
    try {
      final response = await _api.getEvents();
      events.value = (response.data as List)
          .map((e) => Event.fromJson(e))
          .toList();
    } catch (e) {
      error.value = 'Failed to load events';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchEvent(int id) async {
    isLoading.value = true;
    error.value = '';
    
    try {
      final response = await _api.getEvent(id);
      selectedEvent.value = Event.fromJson(response.data);
    } catch (e) {
      error.value = 'Failed to load event';
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> registerForEvent(int eventId, Map<String, dynamic> data) async {
    isLoading.value = true;
    error.value = '';
    
    try {
      await _api.registerForEvent(eventId, data);
      isLoading.value = false;
      return true;
    } catch (e) {
      error.value = 'Registration failed';
      isLoading.value = false;
      return false;
    }
  }
}
