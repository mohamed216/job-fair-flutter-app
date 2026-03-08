class Applicant {
  final int id;
  final int eventId;
  final int timeSlotId;
  final String name;
  final String email;
  final String phone;
  final String education;
  final String? experience;
  final String? skills;
  final String qrCode;
  final String status;
  final TimeSlot? timeSlot;
  final Event? event;

  Applicant({
    required this.id,
    required this.eventId,
    required this.timeSlotId,
    required this.name,
    required this.email,
    required this.phone,
    required this.education,
    this.experience,
    this.skills,
    required this.qrCode,
    required this.status,
    this.timeSlot,
    this.event,
  });

  factory Applicant.fromJson(Map<String, dynamic> json) {
    return Applicant(
      id: json['id'] ?? 0,
      eventId: json['event_id'] ?? 0,
      timeSlotId: json['time_slot_id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      education: json['education'] ?? '',
      experience: json['experience'],
      skills: json['skills'],
      qrCode: json['qr_code'] ?? '',
      status: json['status'] ?? 'registered',
      timeSlot: json['time_slot'] != null 
          ? TimeSlot.fromJson(json['time_slot']) 
          : null,
      event: json['event'] != null 
          ? Event.fromJson(json['event']) 
          : null,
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

class Event {
  final int id;
  final String name;

  Event({required this.id, required this.name});

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}
