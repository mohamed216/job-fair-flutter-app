import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../controllers/event_controller.dart';
import '../../widgets/responsive_container.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  final _eventController = Get.find<EventController>();
  late int eventId;

  @override
  void initState() {
    super.initState();
    eventId = int.parse(Get.parameters['id'] ?? '0');
    _eventController.fetchEvent(eventId);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          if (_eventController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final event = _eventController.selectedEvent.value;
          if (event == null) {
            return const Center(child: Text('Event not found'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event Header
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.name,
                          style: TextStyle(
                            fontSize: isTablet ? 28 : 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (event.description != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            event.description!,
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                        const SizedBox(height: 16),
                        _buildInfoRow(Icons.calendar_today, event.eventDate, isTablet),
                        _buildInfoRow(Icons.location_on, event.location, isTablet),
                        _buildInfoRow(Icons.schedule, '${event.startTime} - ${event.endTime}', isTablet),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Companies
                if (event.companies.isNotEmpty) ...[
                  Text(
                    'Companies (${event.companies.length})',
                    style: TextStyle(
                      fontSize: isTablet ? 20 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: isTablet ? 120 : 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: event.companies.length,
                      itemBuilder: (context, index) {
                        final company = event.companies[index];
                        return Card(
                          margin: const EdgeInsets.only(right: 8),
                          child: Container(
                            width: isTablet ? 150 : 120,
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.business, size: isTablet ? 32 : 24),
                                const SizedBox(height: 4),
                                Text(
                                  company.name,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                if (company.boothNumber != null)
                                  Text(
                                    'Booth ${company.boothNumber}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Time Slots
                if (event.timeSlots.isNotEmpty) ...[
                  Text(
                    'Available Time Slots',
                    style: TextStyle(
                      fontSize: isTablet ? 20 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...event.timeSlots.map((slot) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Icon(
                        slot.isFull ? Icons.block : Icons.schedule,
                        color: slot.isFull ? AppColors.error : AppColors.primary,
                      ),
                      title: Text('${slot.startTime} - ${slot.endTime}'),
                      subtitle: Text(
                        slot.isFull 
                            ? 'Full' 
                            : '${slot.availableSlots} slots available',
                      ),
                      trailing: slot.isFull 
                          ? const Text('Full', style: TextStyle(color: AppColors.error))
                          : const Icon(Icons.chevron_right),
                      onTap: slot.isFull ? null : () => Get.toNamed('/applicant/register/$eventId'),
                    ),
                  )),
                ],
              ],
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/applicant/register/$eventId'),
        icon: const Icon(Icons.how_to_reg),
        label: const Text('Register'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: isTablet ? 20 : 16, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(fontSize: isTablet ? 16 : 14),
          ),
        ],
      ),
    );
  }
}
