import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/newsfeed_repository.dart';
import '../models/newsfeed_model.dart';
import '../../auth/providers/auth_provider.dart';

class NewsfeedNotifier extends StateNotifier<AsyncValue<List<Post>>> {
  final NewsfeedRepository _repository;
  final Ref _ref;

  NewsfeedNotifier(this._repository, this._ref) : super(const AsyncValue.loading());

  Future<void> loadNewsfeed({
    int page = 1,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    state = const AsyncValue.loading();
    try {
      final posts = await _repository.getNewsfeed(
        page: page,
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );
      
      final currentPosts = state.value ?? [];
      if (page == 1) {
        state = AsyncValue.data(posts);
      } else {
        state = AsyncValue.data([...currentPosts, ...posts]);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> refreshNewsfeed() async {
    await loadNewsfeed(page: 1);
  }

  Future<void> loadMorePosts() async {
    final currentPosts = state.value ?? [];
    if (currentPosts.isEmpty) return;
    
    final nextPage = (currentPosts.length ~/ 20) + 1;
    await loadNewsfeed(page: nextPage);
  }

  Future<void> createPost({
    required String content,
    PostType postType = PostType.text,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    LocationData? locationData,
  }) async {
    try {
      final post = await _repository.createPost(
        content: content,
        postType: postType,
        mediaUrl: mediaUrl,
        mediaType: mediaType,
        mediaSize: mediaSize,
        locationData: locationData,
      );

      final currentPosts = state.value ?? [];
      state = AsyncValue.data([post, ...currentPosts]);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> likePost(String postId) async {
    try {
      await _repository.likePost(postId);
      await _updatePostLikeStatus(postId, true);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> unlikePost(String postId) async {
    try {
      await _repository.unlikePost(postId);
      await _updatePostLikeStatus(postId, false);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> addComment({
    required String postId,
    required String content,
    String? parentId,
  }) async {
    try {
      await _repository.addComment(
        postId: postId,
        content: content,
        parentId: parentId,
      );
      // Refresh the specific post
      await _refreshPost(postId);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> deletePost(String postId) async {
    try {
      await _repository.deletePost(postId);
      
      final currentPosts = state.value ?? [];
      state = AsyncValue.data(
        currentPosts.where((post) => post.id != postId).toList(),
      );
    } catch (e) {
      // Handle error
    }
  }

  Future<void> _updatePostLikeStatus(String postId, bool isLiked) async {
    final currentPosts = state.value ?? [];
    final updatedPosts = currentPosts.map((post) {
      if (post.id == postId) {
        return post.copyWith(
          isLiked: isLiked,
          likesCount: isLiked ? post.likesCount + 1 : post.likesCount - 1,
        );
      }
      return post;
    }).toList();
    
    state = AsyncValue.data(updatedPosts);
  }

  Future<void> _refreshPost(String postId) async {
    // This would require getting a single post from the repository
    // For now, we'll just refresh the entire feed
    await refreshNewsfeed();
  }
}

class PostDetailNotifier extends StateNotifier<AsyncValue<Post>> {
  final NewsfeedRepository _repository;

  PostDetailNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadPost(String postId) async {
    state = const AsyncValue.loading();
    try {
      final posts = await _repository.getNewsfeed();
      final post = posts.firstWhere((p) => p.id == postId);
      state = AsyncValue.data(post);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

// Providers
final newsfeedRepositoryProvider = Provider<NewsfeedRepository>((ref) => NewsfeedRepository());

final newsfeedProvider = StateNotifierProvider<NewsfeedNotifier, AsyncValue<List<Post>>>((ref) {
  return NewsfeedNotifier(ref.read(newsfeedRepositoryProvider), ref);
});

final postDetailProvider = StateNotifierProvider.family<PostDetailNotifier, AsyncValue<Post>, String>((ref, postId) {
  return PostDetailNotifier(ref.read(newsfeedRepositoryProvider));
});