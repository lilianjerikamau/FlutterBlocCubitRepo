import 'package:clean_flutter_app/core/api/api_service.dart';


class FakeApiService implements ApiService {

  @override
  Future<List<String>> fetchPosts() async {
    return ["Post A", "Post B"];
  }
}