import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/company_controller.dart';
import '../../widgets/responsive_container.dart';

class CompanyDashboardScreen extends StatefulWidget {
  const CompanyDashboardScreen({super.key});

  @override
  State<CompanyDashboardScreen> createState() => _CompanyDashboardScreenState();
}

class _CompanyDashboardScreenState extends State<CompanyDashboardScreen> {
  final _auth = Get.find<AuthController>();
  final _companyController = Get.find<CompanyController>();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _companyController.fetchVisits();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _auth.logout(),
          ),
        ],
      ),
      body: ResponsiveContainer(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildDashboard(isTablet),
            _buildVisitsList(isTablet),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/company/scan'),
        icon: const Icon(Icons.qr_code_scanner),
        label: const Text('Scan QR'),
        backgroundColor: AppColors.primary,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.people),
            selectedIcon: Icon(Icons.people),
            label: 'Scans',
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard(bool isTablet) {
    return RefreshIndicator(
      onRefresh: () => _companyController.fetchVisits(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome
            Text(
              'Welcome, ${_auth.currentUser.value?.name ?? "Company"}',
              style: TextStyle(
                fontSize: isTablet ? 24 : 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Stats
            Obx(() => Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Scans',
                    _companyController.totalVisits.toString(),
                    Icons.qr_code_scanner,
                    AppColors.primary,
                    isTablet,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Shortlisted',
                    _companyController.shortlistedCount.toString(),
                    Icons.star,
                    AppColors.secondary,
                    isTablet,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Rejected',
                    _companyController.rejectedCount.toString(),
                    Icons.close,
                    AppColors.error,
                    isTablet,
                  ),
                ),
              ],
            )),
            const SizedBox(height: 24),

            // Recent Scans
            Text(
              'Recent Scans',
              style: TextStyle(
                fontSize: isTablet ? 20 : 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Obx(() {
              if (_companyController.visits.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.qr_code_scanner,
                            size: 48,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No scans yet',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return Column(
                children: _companyController.visits.take(5).map((visit) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: const Icon(Icons.person, color: AppColors.primary),
                      ),
                      title: Text(visit.applicant?.name ?? 'Unknown'),
                      subtitle: Text(visit.visitedAt),
                      trailing: _buildStatusChip(visit.status),
                      onTap: () => Get.toNamed('/company/applicant'),
                    ),
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, bool isTablet) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        child: Column(
          children: [
            Icon(icon, color: color, size: isTablet ? 32 : 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: isTablet ? 28 : 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: isTablet ? 12 : 10,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'shortlisted':
        color = AppColors.secondary;
        break;
      case 'rejected':
        color = AppColors.error;
        break;
      default:
        color = AppColors.primary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildVisitsList(bool isTablet) {
    return Obx(() {
      if (_companyController.visits.isEmpty) {
        return const Center(child: Text('No visits yet'));
      }

      return ListView.builder(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        itemCount: _companyController.visits.length,
        itemBuilder: (context, index) {
          final visit = _companyController.visits[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Text(visit.applicant?.name ?? 'Unknown'),
              subtitle: Text(visit.visitedAt),
              trailing: _buildStatusChip(visit.status),
              onTap: () => Get.toNamed('/company/applicant'),
            ),
          );
        },
      );
    });
  }
}
