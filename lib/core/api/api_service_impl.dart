import 'api_service.dart';

/// REAL IMPLEMENTATION (DATA LAYER)
/// Replace with Dio/HTTP in real app

class ApiServiceImpl implements ApiService {

  @override
  Future<List<String>> fetchPosts() async {

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      "Real Post 1",
      "Real Post 2",
      "Real Post 3",
    ];
  }
}