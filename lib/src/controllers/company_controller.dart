import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/applicant_model.dart';

class CompanyController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  
  final RxList<CompanyVisit> visits = <CompanyVisit>[].obs;
  final Rx<Applicant?> scannedApplicant = Rx<Applicant?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVisits();
  }

  Future<void> fetchVisits() async {
    isLoading.value = true;
    error.value = '';
    
    try {
      final response = await _api.getCompanyVisits();
      visits.value = (response.data as List)
          .map((e) => CompanyVisit.fromJson(e))
          .toList();
    } catch (e) {
      error.value = 'Failed to load visits';
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> scanQRCode(String qrCode) async {
    isLoading.value = true;
    error.value = '';
    scannedApplicant.value = null;
    
    try {
      final response = await _api.lookupApplicant(qrCode);
      scannedApplicant.value = Applicant.fromJson(response.data);
      isLoading.value = false;
      return true;
    } catch (e) {
      error.value = 'Applicant not found';
      isLoading.value = false;
      return false;
    }
  }

  int get totalVisits => visits.length;
  int get shortlistedCount => visits.where((v) => v.status == 'shortlisted').length;
  int get rejectedCount => visits.where((v) => v.status == 'rejected').length;
}

class CompanyVisit {
  final int id;
  final int companyId;
  final int applicantId;
  final String? notes;
  final String status;
  final String visitedAt;
  final Applicant? applicant;

  CompanyVisit({
    required this.id,
    required this.companyId,
    required this.applicantId,
    this.notes,
    required this.status,
    required this.visitedAt,
    this.applicant,
  });

  factory CompanyVisit.fromJson(Map<String, dynamic> json) {
    return CompanyVisit(
      id: json['id'] ?? 0,
      companyId: json['company_id'] ?? 0,
      applicantId: json['applicant_id'] ?? 0,
      notes: json['notes'],
      status: json['status'] ?? 'viewed',
      visitedAt: json['visited_at'] ?? '',
      applicant: json['applicant'] != null 
          ? Applicant.fromJson(json['applicant']) 
          : null,
    );
  }
}
