import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../controllers/company_controller.dart';
import '../../widgets/responsive_container.dart';

class ApplicantDetailsScreen extends StatefulWidget {
  const ApplicantDetailsScreen({super.key});

  @override
  State<ApplicantDetailsScreen> createState() => _ApplicantDetailsScreenState();
}

class _ApplicantDetailsScreenState extends State<ApplicantDetailsScreen> {
  final _companyController = Get.find<CompanyController>();
  final _notesController = TextEditingController();
  String _selectedStatus = 'viewed';

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Applicant Details'),
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final applicant = _companyController.scannedApplicant.value;

          if (applicant == null) {
            return const Center(
              child: Text('No applicant data'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: isTablet ? 40 : 30,
                          backgroundColor: AppColors.primary,
                          child: Text(
                            applicant.name.isNotEmpty 
                                ? applicant.name[0].toUpperCase() 
                                : '?',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                applicant.name,
                                style: TextStyle(
                                  fontSize: isTablet ? 24 : 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                applicant.education,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: isTablet ? 16 : 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Contact Info
                Text(
                  'Contact Information',
                  style: TextStyle(
                    fontSize: isTablet ? 18 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                    child: Column(
                      children: [
                        _buildInfoRow(Icons.email, applicant.email, isTablet),
                        const Divider(),
                        _buildInfoRow(Icons.phone, applicant.phone, isTablet),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Experience
                if (applicant.experience != null && applicant.experience!.isNotEmpty) ...[
                  Text(
                    'Experience',
                    style: TextStyle(
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                      child: Text(
                        applicant.experience!,
                        style: TextStyle(fontSize: isTablet ? 16 : 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Skills
                if (applicant.skills != null && applicant.skills!.isNotEmpty) ...[
                  Text(
                    'Skills',
                    style: TextStyle(
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: applicant.skills!.split(',').map((skill) {
                          return Chip(
                            label: Text(skill.trim()),
                            backgroundColor: AppColors.primary.withOpacity(0.1),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Actions
                Text(
                  'Actions',
                  style: TextStyle(
                    fontSize: isTablet ? 18 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Status',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: [
                            ChoiceChip(
                              label: const Text('Viewed'),
                              selected: _selectedStatus == 'viewed',
                              onSelected: (selected) {
                                setState(() {
                                  _selectedStatus = 'viewed';
                                });
                              },
                            ),
                            ChoiceChip(
                              label: const Text('Shortlist'),
                              selected: _selectedStatus == 'shortlisted',
                              onSelected: (selected) {
                                setState(() {
                                  _selectedStatus = 'shortlisted';
                                });
                              },
                            ),
                            ChoiceChip(
                              label: const Text('Reject'),
                              selected: _selectedStatus == 'rejected',
                              onSelected: (selected) {
                                setState(() {
                                  _selectedStatus = 'rejected';
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _notesController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            labelText: 'Notes',
                            hintText: 'Add notes about this applicant...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // Save notes logic here
                              Get.snackbar(
                                'Success',
                                'Notes saved successfully',
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text('Save Notes'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: isTablet ? 24 : 20, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(fontSize: isTablet ? 16 : 14),
          ),
        ],
      ),
    );
  }
}
