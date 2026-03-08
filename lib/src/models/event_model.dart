class Event {
  final int id;
  final String name;
  final String? description;
  final String eventDate;
  final String location;
  final String startTime;
  final String endTime;
  final String status;
  final List<Company> companies;
  final List<TimeSlot> timeSlots;

  Event({
    required this.id,
    required this.name,
    this.description,
    required this.eventDate,
    required this.location,
    required this.startTime,
    required this.endTime,
    required this.status,
    this.companies = const [],
    this.timeSlots = const [],
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      eventDate: json['event_date'] ?? '',
      location: json['location'] ?? '',
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      status: json['status'] ?? 'inactive',
      companies: (json['companies'] as List<dynamic>?)
              ?.map((e) => Company.fromJson(e))
              .toList() ??
          [],
      timeSlots: (json['time_slots'] as List<dynamic>?)
              ?.map((e) => TimeSlot.fromJson(e))
              .toList() ??
          [],
    );
  }

  bool get isActive => status == 'active';
}

class Company {
  final int id;
  final String name;
  final String? logo;
  final String? description;
  final String contactEmail;
  final String? boothNumber;

  Company({
    required this.id,
    required this.name,
    this.logo,
    this.description,
    required this.contactEmail,
    this.boothNumber,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      logo: json['logo'],
      description: json['description'],
      contactEmail: json['contact_email'] ?? '',
      boothNumber: json['booth_number'],
    );
  }
}

class TimeSlot {
  final int id;
  final String startTime;
  final String endTime;
  final int capacity;
  final int registeredCount;

  TimeSlot({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.capacity,
    required this.registeredCount,
  });

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      id: json['id'] ?? 0,
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      capacity: json['capacity'] ?? 0,
      registeredCount: json['registered_count'] ?? 0,
    );
  }

  int get availableSlots => capacity - registeredCount;
  bool get isFull => availableSlots <= 0;
}
