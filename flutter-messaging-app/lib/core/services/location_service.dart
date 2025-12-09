import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/profile/repositories/user_repository.dart';
import '../../features/profile/providers/friend_provider.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  LocationPermission? _permission;
  Position? _currentPosition;
  String? _currentAddress;

  Future<void> initialize() async {
    await _checkPermission();
    await _getCurrentLocation();
  }

  Future<void> _checkPermission() async {
    _permission = await Geolocator.checkPermission();

    if (_permission == LocationPermission.denied) {
      _permission = await Geolocator.requestPermission();
    }

    if (_permission == LocationPermission.deniedForever) {
      throw Exception('Location permission permanently denied');
    }
  }

  Future<void> _getCurrentLocation() async {
    if (_permission == null || _permission!.index < 2) {
      // index < 2 means denied or denied forever
      await _checkPermission();
    }

    try {
      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      await _getAddressFromCoordinates();
    } catch (e) {
      throw Exception('Failed to get location: $e');
    }
  }

  Future<void> _getAddressFromCoordinates() async {
    if (_currentPosition == null) return;

    try {
      final placemarks = await placemarkFromCoordinates(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        _currentAddress = _formatAddress(place);
      }
    } catch (e) {
      print('Error getting address: $e');
    }
  }

  String _formatAddress(Placemark place) {
    final parts = <String>[];

    if (place.street?.isNotEmpty == true) parts.add(place.street!);
    if (place.locality?.isNotEmpty == true) parts.add(place.locality!);
    if (place.administrativeArea?.isNotEmpty == true)
      parts.add(place.administrativeArea!);
    if (place.country?.isNotEmpty == true) parts.add(place.country!);

    return parts.join(', ');
  }

  Future<Position?> getCurrentPosition() async {
    if (_currentPosition == null) {
      await _getCurrentLocation();
    }
    return _currentPosition;
  }

  String? getCurrentAddress() {
    return _currentAddress;
  }

  LocationPermission? getPermission() {
    return _permission;
  }

  Future<bool> isWithinRadius({
    required double userLat,
    required double userLng,
    required double targetLat,
    required double targetLng,
    required double radiusKm,
  }) async {
    final distance = Geolocator.distanceBetween(
      userLat,
      userLng,
      targetLat,
      targetLng,
    );

    return distance <= (radiusKm * 1000); // Convert km to meters
  }

  Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      ),
    );
  }
}

class LocationNotifier extends StateNotifier<AsyncValue<LocationData>> {
  final LocationService _locationService;
  final UserRepository _userRepository;

  LocationNotifier(this._locationService, this._userRepository)
      : super(const AsyncValue.loading());

  Future<void> initialize() async {
    state = const AsyncValue.loading();

    try {
      await _locationService.initialize();

      final position = await _locationService.getCurrentPosition();
      final address = _locationService.getCurrentAddress();

      if (position != null) {
        // Update location on server
        await _userRepository.updateLocation(
          latitude: position!.latitude,
          longitude: position!.longitude,
          address: address,
        );

        state = AsyncValue.data(LocationData(
          position: position!,
          address: address ?? 'Unknown Location',
          permission: _locationService.getPermission(),
        ));
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> requestPermission() async {
    try {
      await Geolocator.requestPermission();
      await initialize();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> refreshLocation() async {
    await initialize();
  }
}

class LocationData {
  final Position position;
  final String address;
  final LocationPermission? permission;

  LocationData({
    required this.position,
    required this.address,
    this.permission,
  });

  double get latitude => position.latitude;
  double get longitude => position.longitude;
}

// Providers
final locationServiceProvider =
    Provider<LocationService>((ref) => LocationService());

final locationProvider =
    StateNotifierProvider<LocationNotifier, AsyncValue<LocationData>>((ref) {
  return LocationNotifier(
    ref.read(locationServiceProvider),
    ref.read(userRepositoryProvider),
  );
});
