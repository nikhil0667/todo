import '../api/api_service.dart';
import '../model/Posts.dart';

class PostRepository {
  final ApiService apiService;

  PostRepository(this.apiService);

  Future<List<Posts>> fetchPosts() async {
    List<Posts> user = await apiService.getPosts();
    return user;
  }
}
