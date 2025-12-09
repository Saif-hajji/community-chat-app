import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/group_repository.dart';
import '../models/group_model.dart';

class GroupNotifier extends StateNotifier<AsyncValue<List<Group>>> {
  final GroupRepository _repository;

  GroupNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadGroups() async {
    state = const AsyncValue.loading();
    try {
      final groups = await _repository.getGroups();
      state = AsyncValue.data(groups);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> createGroup({
    required String name,
    String? description,
    bool isPublic = false,
    int maxMembers = 200,
    double? latitude,
    double? longitude,
    double? radius,
    List<String>? memberIds,
  }) async {
    try {
      final group = await _repository.createGroup(
        name: name,
        description: description,
        isPublic: isPublic,
        maxMembers: maxMembers,
        latitude: latitude,
        longitude: longitude,
        radius: radius,
        memberIds: memberIds,
      );

      final currentGroups = state.value ?? [];
      state = AsyncValue.data([group, ...currentGroups]);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> updateGroup({
    required String groupId,
    String? name,
    String? description,
    String? avatarUrl,
    bool? isPublic,
    int? maxMembers,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    try {
      await _repository.updateGroup(
        groupId: groupId,
        name: name,
        description: description,
        avatarUrl: avatarUrl,
        isPublic: isPublic,
        maxMembers: maxMembers,
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );

      await loadGroups(); // Refresh groups list
    } catch (e) {
      // Handle error
    }
  }

  Future<void> deleteGroup(String groupId) async {
    try {
      await _repository.deleteGroup(groupId);
      
      final currentGroups = state.value ?? [];
      state = AsyncValue.data(
        currentGroups.where((group) => group.id != groupId).toList(),
      );
    } catch (e) {
      // Handle error
    }
  }

  Future<void> addMember({
    required String groupId,
    required String userId,
    String role = 'MEMBER',
  }) async {
    try {
      await _repository.addMember(
        groupId: groupId,
        userId: userId,
        role: role,
      );
    } catch (e) {
      // Handle error
    }
  }

  Future<void> removeMember({
    required String groupId,
    required String userId,
  }) async {
    try {
      await _repository.removeMember(
        groupId: groupId,
        userId: userId,
      );
    } catch (e) {
      // Handle error
    }
  }

  Future<void> joinGroup({
    required String groupId,
    String? inviteCode,
  }) async {
    try {
      await _repository.joinGroup(
        groupId: groupId,
        inviteCode: inviteCode,
      );
      await loadGroups(); // Refresh groups list
    } catch (e) {
      // Handle error
    }
  }

  Future<void> leaveGroup(String groupId) async {
    try {
      await _repository.leaveGroup(groupId);
      await loadGroups(); // Refresh groups list
    } catch (e) {
      // Handle error
    }
  }

  Future<String> generateInviteCode(String groupId) async {
    try {
      return await _repository.generateInviteCode(groupId);
    } catch (e) {
      throw Exception('Failed to generate invite code: $e');
    }
  }

  Future<Group> joinByInviteCode(String inviteCode) async {
    try {
      final group = await _repository.joinByInviteCode(inviteCode);
      
      final currentGroups = state.value ?? [];
      state = AsyncValue.data([group, ...currentGroups]);
      
      return group;
    } catch (e) {
      throw Exception('Failed to join group: $e');
    }
  }
}

class GroupDetailNotifier extends StateNotifier<AsyncValue<Group>> {
  final GroupRepository _repository;

  GroupDetailNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadGroup(String groupId) async {
    state = const AsyncValue.loading();
    try {
      final group = await _repository.getGroup(groupId);
      state = AsyncValue.data(group);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> loadMembers(String groupId) async {
    try {
      final members = await _repository.getMembers(groupId);
      
      final currentGroup = state.value;
      if (currentGroup != null) {
        state = AsyncValue.data(currentGroup!.copyWith(members: members));
      }
    } catch (e) {
      // Handle error
    }
  }
}

// Providers
final groupRepositoryProvider = Provider<GroupRepository>((ref) => GroupRepository());

final groupsProvider = StateNotifierProvider<GroupNotifier, AsyncValue<List<Group>>>((ref) {
  return GroupNotifier(ref.read(groupRepositoryProvider));
});

final groupDetailProvider = StateNotifierProvider.family<GroupDetailNotifier, AsyncValue<Group>, String>((ref, groupId) {
  return GroupDetailNotifier(ref.read(groupRepositoryProvider));
});