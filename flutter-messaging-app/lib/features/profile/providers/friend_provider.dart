import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/user_repository.dart';
import '../../../features/auth/models/user_model.dart';
import '../../auth/providers/auth_provider.dart';

class FriendNotifier extends StateNotifier<AsyncValue<List<User>>> {
  final UserRepository _repository;
  final Ref _ref;

  FriendNotifier(this._repository, this._ref)
      : super(const AsyncValue.loading());

  Future<void> loadFriends() async {
    state = const AsyncValue.loading();
    try {
      final friends = await _repository.getFriends();
      state = AsyncValue.data(friends);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> sendFriendRequest(String userId) async {
    try {
      await _repository.sendFriendRequest(userId);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> acceptFriendRequest(String requestId) async {
    try {
      await _repository.acceptFriendRequest(requestId);
      await loadFriends(); // Refresh friends list
    } catch (e) {
      // Handle error
    }
  }

  Future<void> declineFriendRequest(String requestId) async {
    try {
      await _repository.declineFriendRequest(requestId);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> blockUser(String userId) async {
    try {
      await _repository.blockUser(userId);
      await loadFriends(); // Refresh friends list
    } catch (e) {
      // Handle error
    }
  }

  Future<void> unblockUser(String userId) async {
    try {
      await _repository.unblockUser(userId);
      await loadFriends(); // Refresh friends list
    } catch (e) {
      // Handle error
    }
  }
}

class NearbyUsersNotifier extends StateNotifier<AsyncValue<List<User>>> {
  final UserRepository _repository;

  NearbyUsersNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> searchNearbyUsers({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  }) async {
    state = const AsyncValue.loading();
    try {
      final users = await _repository.searchNearbyUsers(
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );
      state = AsyncValue.data(users);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

class FriendRequestsNotifier extends StateNotifier<AsyncValue<List<User>>> {
  final UserRepository _repository;

  FriendRequestsNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadFriendRequests() async {
    state = const AsyncValue.loading();
    try {
      final requests = await _repository.getFriendRequests();
      state = AsyncValue.data(requests);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

// Providers
final userRepositoryProvider =
    Provider<UserRepository>((ref) => UserRepository());

final friendsProvider =
    StateNotifierProvider<FriendNotifier, AsyncValue<List<User>>>((ref) {
  return FriendNotifier(ref.read(userRepositoryProvider), ref);
});

final nearbyUsersProvider =
    StateNotifierProvider<NearbyUsersNotifier, AsyncValue<List<User>>>((ref) {
  return NearbyUsersNotifier(ref.read(userRepositoryProvider));
});

final friendRequestsProvider =
    StateNotifierProvider<FriendRequestsNotifier, AsyncValue<List<User>>>(
        (ref) {
  return FriendRequestsNotifier(ref.read(userRepositoryProvider));
});
