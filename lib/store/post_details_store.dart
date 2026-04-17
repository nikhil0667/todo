import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:mobx/mobx.dart';
import 'package:todo/data/api/api_service.dart';
import 'package:todo/data/api/dio_client.dart';
import 'package:todo/data/model/Posts.dart';
import 'package:todo/data/repository/post_repository.dart';
import 'package:todo/data/service/hive_post_service.dart';

part 'post_details_store.g.dart';

class PostDetailsStore = _PostDetailsStore with _$PostDetailsStore;

final postDetailsStore = PostDetailsStore();
final Dio dio = DioClient().dio;
final ApiService apiService = ApiService(dio);
final PostRepository repository = PostRepository(apiService);

abstract class _PostDetailsStore with Store {
  @observable
  bool isLoading = true;

  @observable
  String error = "";

  @observable
  ObservableList<Posts> postResponse = ObservableList();

  @action
  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      error = "";
      postResponse = ObservableList.of(await repository.fetchPosts());
      if (postResponse.isNotEmpty) {
        await HivePostService.clearAllPosts();
        HivePostService.addPosts(postResponse.toList());
      } else {
        log("ELSE CALL");
      }
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
          error = "No internet connection. Showing cached data.";

          break;
        case DioExceptionType.connectionTimeout:
          error = "Connection Time out. Please try again";
          break;
        case DioExceptionType.receiveTimeout:
          error = "Request timed out. Please try again.";
          break;
        case DioExceptionType.badResponse:
          error = "Server error (${e.response?.statusCode}). Please try again.";
          break;
        default:
          error = "Something went wrong. Please try again.";
      }
    } catch (e) {
      error = "Unexpected error occurred.";
      log("Unexpected Error: ${e.toString()}");
    } finally {
      isLoading = false;
    }
  }
}
