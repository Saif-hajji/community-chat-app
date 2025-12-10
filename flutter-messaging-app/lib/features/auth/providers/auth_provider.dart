import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../features/auth/models/user_model.dart';
import '../repositories/auth_repository.dart';

class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AsyncValue.loading()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    // For development/testing: uncomment the line below to bypass authentication
    // state = AsyncValue.data(User(
    //     id: 'test-user',
    //     username: 'testuser',
    //     displayName: 'Test User',
    //     phoneNumber: '+1234567890',
    //     createdAt: DateTime.now(),
    //     updatedAt: DateTime.now()));

    try {
      final user = await _repository.getCurrentUser();
      state = AsyncValue.data(user);
    } catch (e) {
      state = const AsyncValue.data(null);
    }
  }

  Future<void> sendOTP(String phoneNumber) async {
    state = const AsyncValue.loading();
    try {
      await _repository.sendOTP(phoneNumber);
      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> verifyOTP(String phoneNumber, String otp) async {
    state = const AsyncValue.loading();
    try {
      final user = await _repository.verifyOTP(phoneNumber, otp);
      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> updateProfile({
    required String username,
    required String displayName,
    String? bio,
    String? avatarUrl,
  }) async {
    state = const AsyncValue.loading();
    try {
      final currentUser = state.value;
      if (currentUser == null) {
        throw Exception('No authenticated user');
      }

      final updatedUser = await _repository.updateProfile(
        userId: currentUser.id,
        username: username,
        displayName: displayName,
        bio: bio,
        avatarUrl: avatarUrl,
      );

      state = AsyncValue.data(updatedUser);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> logout() async {
    try {
      await _repository.logout();
      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> deleteAccount() async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteAccount();
      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final authProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState.maybeWhen(
    data: (user) => user != null,
    orElse: () => false,
  );
});

final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.maybeWhen(
    data: (user) => user,
    orElse: () => null,
  );
});
