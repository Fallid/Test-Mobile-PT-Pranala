
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:test_mobile/app/data/models/todo_list_model.dart';
import 'package:test_mobile/app/utils/app_config.dart';

class ToDoProvider extends GetxService {
  late final Dio _dio;
  final String _todoEndpoint = 'todos';

  @override
  void onInit() {
    super.onInit();
    final endpoint = AppConfig.baseAPI;

    if (endpoint == null) {
      throw Exception("BASE API not found");
    }

    final options = BaseOptions(
      baseUrl: endpoint,
      connectTimeout: const Duration(microseconds: 10000000),
      receiveTimeout: const Duration(microseconds: 10000000),
      headers: {'Content-Type': 'application/json'},
    );
    _dio = Dio(options);

    _dio.interceptors.add(LogInterceptor(request: true, responseBody: true));
  }

  Future<List<TodoList>> getTasks() async {
    try {
      final response = await _dio.get(_todoEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> taskList = response.data;
        return taskList.map((json) => TodoList.fromJson(json)).toList();
      } else {
        throw Exception(
          'Failed to load task with status code:${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception("Failed to fetch task : $e");
    } catch (e) {
      throw Exception("Unknown Get Task Error : $e");
    }
  }
}
