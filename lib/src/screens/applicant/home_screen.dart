import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/event_controller.dart';
import '../../widgets/responsive_container.dart';

class ApplicantHomeScreen extends StatefulWidget {
  const ApplicantHomeScreen({super.key});

  @override
  State<ApplicantHomeScreen> createState() => _ApplicantHomeScreenState();
}

class _ApplicantHomeScreenState extends State<ApplicantHomeScreen> {
  int _currentIndex = 0;
  final _auth = Get.find<AuthController>();
  final _eventController = Get.find<EventController>();

  @override
  void initState() {
    super.onInit();
    _eventController.fetchEvents();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Fair'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => _showProfileDialog(),
          ),
        ],
      ),
      body: ResponsiveContainer(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildEventsList(isTablet),
            _buildMyQRView(),
          ],
        ),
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
            icon: Icon(Icons.event),
            selectedIcon: Icon(Icons.event),
            label: 'Events',
          ),
          NavigationDestination(
            icon: Icon(Icons.qr_code),
            selectedIcon: Icon(Icons.qr_code),
            label: 'My QR',
          ),
        ],
      ),
    );
  }

  Widget _buildEventsList(bool isTablet) {
    return RefreshIndicator(
      onRefresh: () => _eventController.fetchEvents(),
      child: Obx(() {
        if (_eventController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_eventController.events.isEmpty) {
          return const Center(
            child: Text('No active events'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          itemCount: _eventController.events.length,
          itemBuilder: (context, index) {
            final event = _eventController.events[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: InkWell(
                onTap: () => Get.toNamed('/applicant/event/${event.id}'),
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.work_outline,
                              color: AppColors.primary,
                              size: isTablet ? 32 : 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  event.name,
                                  style: TextStyle(
                                    fontSize: isTablet ? 20 : 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${event.eventDate} • ${event.location}',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: isTablet ? 14 : 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.business, size: 16, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            '${event.companies.length} Companies',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                          const SizedBox(width: 16),
                          Icon(Icons.schedule, size: 16, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            '${event.startTime} - ${event.endTime}',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Get.toNamed('/applicant/register/${event.id}'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          child: const Text('Register'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildMyQRView() {
    return const Center(
      child: Text('View your QR code here'),
    );
  }

  void _showProfileDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(_auth.currentUser.value?.name ?? 'User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_auth.currentUser.value?.email ?? ''),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              _auth.logout();
            },
            child: const Text('Logout', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
