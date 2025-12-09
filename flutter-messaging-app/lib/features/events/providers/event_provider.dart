import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/event_repository.dart';
import '../models/event_model.dart';

class EventNotifier extends StateNotifier<AsyncValue<List<Event>>> {
  final EventRepository _repository;

  EventNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadEvents({
    int page = 1,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    state = const AsyncValue.loading();
    try {
      final events = await _repository.getEvents(
        page: page,
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );
      
      final currentEvents = state.value ?? [];
      if (page == 1) {
        state = AsyncValue.data(events);
      } else {
        state = AsyncValue.data([...currentEvents, ...events]);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> createEvent({
    required String title,
    String? description,
    required String location,
    required double latitude,
    required double longitude,
    required DateTime startTime,
    required DateTime endTime,
    int? maxAttendees,
    bool isPublic = false,
    Map<String, dynamic>? settings,
  }) async {
    try {
      final event = await _repository.createEvent(
        title: title,
        description: description,
        location: location,
        latitude: latitude,
        longitude: longitude,
        startTime: startTime,
        endTime: endTime,
        maxAttendees: maxAttendees,
        isPublic: isPublic,
        settings: settings,
      );

      final currentEvents = state.value ?? [];
      state = AsyncValue.data([event, ...currentEvents]);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> updateEvent({
    required String eventId,
    String? title,
    String? description,
    String? location,
    double? latitude,
    double? longitude,
    DateTime? startTime,
    DateTime? endTime,
    int? maxAttendees,
    bool? isPublic,
    Map<String, dynamic>? settings,
  }) async {
    try {
      await _repository.updateEvent(
        eventId: eventId,
        title: title,
        description: description,
        location: location,
        latitude: latitude,
        longitude: longitude,
        startTime: startTime,
        endTime: endTime,
        maxAttendees: maxAttendees,
        isPublic: isPublic,
        settings: settings,
      );
      
      await loadEvents(); // Refresh events list
    } catch (e) {
      // Handle error
    }
  }

  Future<void> deleteEvent(String eventId) async {
    try {
      await _repository.deleteEvent(eventId);
      
      final currentEvents = state.value ?? [];
      state = AsyncValue.data(
        currentEvents.where((event) => event.id != eventId).toList(),
      );
    } catch (e) {
      // Handle error
    }
  }

  Future<void> joinEvent(String eventId) async {
    try {
      await _repository.joinEvent(eventId);
      await loadEvents(); // Refresh to update participant count
    } catch (e) {
      // Handle error
    }
  }

  Future<void> leaveEvent(String eventId) async {
    try {
      await _repository.leaveEvent(eventId);
      await loadEvents(); // Refresh to update participant count
    } catch (e) {
      // Handle error
    }
  }

  Future<void> updateRSVP({
    required String eventId,
    required EventParticipantStatus status,
  }) async {
    try {
      await _repository.updateRSVP(
        eventId: eventId,
        status: status,
      );
      await loadEvents(); // Refresh to update participant status
    } catch (e) {
      // Handle error
    }
  }

  Future<void> refreshEvents() async {
    await loadEvents();
  }
}

class EventDetailNotifier extends StateNotifier<AsyncValue<Event>> {
  final EventRepository _repository;

  EventDetailNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadEvent(String eventId) async {
    state = const AsyncValue.loading();
    try {
      final event = await _repository.getEvent(eventId);
      state = AsyncValue.data(event);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> updateEvent({
    required String eventId,
    String? title,
    String? description,
    String? location,
    double? latitude,
    double? longitude,
    DateTime? startTime,
    DateTime? endTime,
    int? maxAttendees,
    bool? isPublic,
    Map<String, dynamic>? settings,
  }) async {
    try {
      await _repository.updateEvent(
        eventId: eventId,
        title: title,
        description: description,
        location: location,
        latitude: latitude,
        longitude: longitude,
        startTime: startTime,
        endTime: endTime,
        maxAttendees: maxAttendees,
        isPublic: isPublic,
        settings: settings,
      );
      
      // Reload event details
      await loadEvent(eventId);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> joinEvent(String eventId) async {
    try {
      await _repository.joinEvent(eventId);
      await loadEvent(eventId); // Refresh to update participant status
    } catch (e) {
      // Handle error
    }
  }

  Future<void> leaveEvent(String eventId) async {
    try {
      await _repository.leaveEvent(eventId);
      await loadEvent(eventId); // Refresh to update participant status
    } catch (e) {
      // Handle error
    }
  }

  Future<void> updateRSVP({
    required String eventId,
    required EventParticipantStatus status,
  }) async {
    try {
      await _repository.updateRSVP(
        eventId: eventId,
        status: status,
      );
      await loadEvent(eventId); // Refresh to update participant status
    } catch (e) {
      // Handle error
    }
  }
}

class MyEventsNotifier extends StateNotifier<AsyncValue<List<Event>>> {
  final EventRepository _repository;

  MyEventsNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadMyEvents() async {
    state = const AsyncValue.loading();
    try {
      final events = await _repository.getMyEvents();
      state = AsyncValue.data(events);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

// Providers
final eventRepositoryProvider = Provider<EventRepository>((ref) => EventRepository());

final eventsProvider = StateNotifierProvider<EventNotifier, AsyncValue<List<Event>>>((ref) {
  return EventNotifier(ref.read(eventRepositoryProvider));
});

final eventDetailProvider = StateNotifierProvider.family<EventDetailNotifier, AsyncValue<Event>, String>((ref, eventId) {
  return EventDetailNotifier(ref.read(eventRepositoryProvider));
});

final myEventsProvider = StateNotifierProvider<MyEventsNotifier, AsyncValue<List<Event>>>((ref) {
  return MyEventsNotifier(ref.read(eventRepositoryProvider));
});